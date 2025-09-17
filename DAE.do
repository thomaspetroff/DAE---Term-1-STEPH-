/* 

Data Analysis Exercise

Written by: Thomas Petroff
Date: 13 November 2024

Last Updated: 13 November 2024

*/

* Set working directory
	cd "/Users/thomaspetroff/Desktop/Term 1/STEPH/DAE" 
	
* open vastcat data set

	use vastcat

* Describe the data
	describe
	codebook
	summ

* 1. Summarize the study sample

	* Describe the data relating to the age and sex of the children
	
		summ sex agegp

		* see how many children are in each age group
		* (0-11 = 1, 12-23 = 2, 24-35 = 3, 36-47 = 4, 48-59 = 5)
			tab agegp sex, col
			tab agegp sex if vita == 1 , col
			
		
		* see how many children are male vs. female in this study
		* male = 1, female = 2
			tab sex // 560 males and 577 females
			
	* Describe the data relating to nutritional status
		
		* anthropometric data 
			
			* waz = weight-for-age z score, coded as 0 = normal or 1 = underwt
				tab wazcat // 710 normal, 427 underwt
				tab wazcat if vita == 1 
				tab sex wazcat , col // tabulate wazcat by sex
				summ wazcat
				describe wazcat
				codebook wazcat
				
			* haz = height-for-age z score, coded as normal or stunted
				tab  // 634 normal, 503 stunted
				tab hazcat if vita == 1 
				tab sex hazcat // tabulate hazcat by sex
				codebook hazcat
				display 634/1137
				display 503/1137
				
			* whz = weight-for-height z score, coded as normal or wasted
				tab whzcat // 1079 normal, 58 wasted
				tab whzcat if vita == 1
				tab sex whzcat // tabulate whzcat by sex
				codebook whzcat
				display 1079/1137
				display 58/1137
		
		* hemoglobin levels
			* 0 = normal
			* 1 = anaemia
				tab anaemia // 730 normal, 407 anaemic
				tab anaemia if vita == 1 
				tab sex anaemia // tabulate hemoglobin levels by sex
			
		* Serum retinol levels (mmol/l)
			* 0 = normal
			* 1 = deficient
				tab vita // 302 normal, 835 deficient
				tab sex vita
				
	* How are the remaining risk factors distributed in the sample?
	
		* BCG vaccination scar
			* 0 = scar is absent
			* 1 = scar is present
				tab bcgscar // quite evenly distributed
				tab bcgscar if vita == 1
				tab sex bcgscar
			
		* has ever had measles
			* 0 = no
			* 1 = yes
				tab measles // majority of children have never had measles
				tab measles if vita == 1
				tab sex measles
				hist measles
	
		* admitted to hospital during past year
			* 0 = no
			* 1 = yes
				tab admitted
				tab admitted if vita == 1
				/* majority of children were not admitted to 
				a hospital during the past year */
				tab sex admitted
				
		* currently breasted
			* 0 = no
			* 1 = yes
				tab currbf // majority of children are currently breasted
				tab currbf if vita == 1
				tab sex currbf
		
		* mother educated
			* 0 = no
			* 1 = yes
				tab motheduc // majority of children have mothers who are not educated
				tab motheduc if vita == 1
				tab sex motheduc
		
		* access to a borehole with pump
			* 1 = yes
			* 2 = not currently functioning
			* 3 = no
				tab handpump 
				tab handpump if vita == 1
				/* majority of children have access to a borehole
				with a handpump */
				tab sex handpump
				
* 2. Look at the association of each individual risk factor with Vitamin A deficiency

	* Age and sex as risk factors for Vitamin A deficiency
	
		tab agegp vita , col chi 
			
			* Odds for each age group
				display 225/103 // agegp = 1
				display 224/87 // agegp = 2
				display 182/63 // agegp = 3
				display 157/37 // agegp = 4
				display 47/12 // agegp = 5
			/* Aside from group 5, the odds of having the outcome of interest
			(Vitamin A deficiency) increase as the age group increases */ 
			
			hist vita , 
			
		tab sex vita , col chi
		tabodds sex vita
		cc vita sex
			
			* Odds for each sex
				display 410/150 // sex = male
				display 425/152 // sex = female
				display (410/150)/(425/152) // Odds ratio = 0.97756863, not significant
				
	* Association between Vitamin A deficiency and each of the nutritional status risk factors
	
		tab vita wazcat , col chi
		cc vita wazcat
		
		tab vita hazcat , col chi
		cc vita  hazcat
		
		tab vita whzcat , col chi 
		cc vita whzcat
		
		tab vita anaemia
		cc vita anaemia
	
	* Association between Vitamin A deficiency and each of the other risk factors
	
		tab vita bcgscar , col chi
		display 428/407
		cc vita bcgscar
		
		tab vita measles , col chi
		display 43/792
		cc vita measles
		
		tab vita admitted , col chi
		display 56/779
		cc vita admitted
		
		
		tab vita currbf , col chi
		tab currbf vita , col chi
		display 565/270
		cc vita currbf
		
		tab vita motheduc , col chi
		display 141/694
		cc vita motheduc
		
		tab vita handpump , col chi
		display 
		cc vita handpump
		
		tabodds vita whzcat
		cc vita whzcat

/* 3. Should an intervention to encourage breastfeeding be recommended as a 
way to reduce Vitamin A deficiency? */
	
	/* On the basis of the individual risk factor analysis in the previous 
	section how is breast feeding associated with Vitamin A deficiency? */
	
	/* Which variables do you need to consider as potential confounders of the 
	relationship between breastfeeding and Vitamin A deficiency? */
	
		// ANS: measles, hospital admittance, mother's education status
	
	/* Carry out the necessary analyses to enable you to draw conclusions about 
	whether any variables do confound the relationship between breastfeeding 
	and Vitamin A deficiency. */
	
		/* Analyze the relationship between breastfeeding and Vitamin A separately
		for each of the two measles strata: */
		
			bysort measles: tab currbf vita, col chi
			* Pooled odds ratio
			mhodds currbf vita, by(measles)
			
		/* Analyze the relationship between breastfeeding and Vitamin A separately
		for each of the two hospital admittance strata: */
			
			bysort admitted: tab currbf vita, col chi
			* Pooled odds ratio
			mhodds currbf vita, by(admitted)
		
		/* Analyze the relationship between breastfeeding and Vitamin A separately
		for each of the two maternal education status strata: */
			
			bysort motheduc: tab currbf vita, col chi
			* Pooled odds ratio
			mhodds currbf vita, by(motheduc)
			tab currbf vita , col chi
			
			tab currbf motheduc , col chi
		
			mhodds currbf vita
		
			
		/* Analyze the relationship between breastfeeding and Vitamin A separately
		for the age strata: */
		
			mhodds currbf vita , by(agegp)
			mhodds currbf vita
			cc currbf vita , by(agegp)
			
			mhodds currbf vita if agegp == 1
			mhodds currbf vita if agegp == 2
			mhodds currbf vita if agegp == 3
			mhodds currbf vita if agegp == 4
			mhodds currbf vita if agegp == 5
			
			tab currbf vita if agegp == 1
			tab currbf vita if agegp == 2
			tab currbf vita if agegp == 3
			tab currbf vita if agegp == 4
			tab currbf vita if agegp == 5
			
			tab currbf vita if agegp == 5 , exact
			mhodds currbf vita 
			
	
	* Present tables summarizing your results in an appropriate way *

	/* Briefly state your conclusions about the relationship between breastfeeding 
	and Vitamin A deficiency, and explain whether, based on this data, you would
	recommend breastfeeding as an intervention against Vitamin A deficiency. */

	



		
	
	
	
	
	
	
	
	
	
	