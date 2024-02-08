From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: 1.0.20211006 -> 1.0.20230411
Date: Thu, 08 Feb 2024 20:55:30 +0000
Message-ID: <286906.r1871240778@nixpkgs.nixlore.dev>
In-Reply-To: <286906@nixpkgs.nixlore.dev>
References: <286906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286906#pullrequestreview-1871240778
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to build the package on x86_64-linux and aarch64-darwin. Since #170299 is still open (IIRC due to failing macOS tests), I ran the [dcm_qa](https://github.com/neurolabusc/dcm_qa) validation script locally:
```console
[nix-shell:~/projects/dcm_qa]$ dcm2niix --version
Chris Rorden's dcm2niiX version v1.0.20230411  (JP2:OpenJPEG) (JP-LS:CharLS) GCC13.2.0 x86-64 (64-bit Linux)
v1.0.20230411

[nix-shell:~/projects/dcm_qa]$ ./batch.sh 
Cleaning output directory: /home/user/projects/dcm_qa/Out
Running command:
dcm2niix -b y -z n -f %p_%s -o /home/user/projects/dcm_qa/Out /home/user/projects/dcm_qa/In
Chris Rorden's dcm2niiX version v1.0.20230411  (JP2:OpenJPEG) (JP-LS:CharLS) GCC13.2.0 x86-64 (64-bit Linux)
Found 105 DICOM file(s)
Image Decompression is new: please validate conversions
Warning: interpolated protocol 'noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_INTERP_AP' may be unsuitable for dwidenoise/mrdegibbs. /home/user/projects/dcm_qa/In/TotalReadoutTime/PF_PAT_POS_PFOV_PEres_INTERP_test2/NOPF_NOPAT_NOPOS_PERES100_ES0P59_BW2222_INTERP_AP_0028/PF_PAT_POS_BW_INTERP_TEST.MR.HEAD_HARMS.0028.0001.2017.09.20.16.16.44.39766.120168028.IMA
Warning: interpolated protocol 'noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_INTERP_PA' may be unsuitable for dwidenoise/mrdegibbs. /home/user/projects/dcm_qa/In/TotalReadoutTime/PF_PAT_POS_PFOV_PEres_INTERP_test2/NOPF_NOPAT_NOPOS_PERES100_ES0P59_BW2222_INTERP_PA_0029/PF_PAT_POS_BW_INTERP_TEST.MR.HEAD_HARMS.0029.0001.2017.09.20.16.16.44.39766.120172126.IMA
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW1112_AP_26 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres50_ES0p59_BW2222_AP_20 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/ax_int_36sl_12 (64x64x36x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/sag_int_35sl_24 (64x64x35x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/ax_asc_36sl_11 (64x64x36x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/ax_asc_36sl_9 (64x64x36x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW2222_AP_24 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/78PF_noPAT_noPOS_PEres100_ES0p59_BW2222_AP_18 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_50POS_PEres100_ES0p59_BW2222_PA_13 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_50POS_PEres100_ES0p59_BW2222_AP_12 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/cor_int_36sl_15 (64x64x36x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/ax_desc_36sl_10 (64x64x36x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres75_ES0p59_BW2222_PA_23 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_PA_9 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_200PFOV_AP_34 (90x180x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/sag_int_36sl_21 (64x64x36x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_p2_noPOS_PEres100_ES0p59_BW2222_AP_10 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_INTERP_PA_29 (180x180x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres75_ES0p59_BW2222_AP_22 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_AP_8 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/sag_asc_36sl_19 (64x64x36x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/58PF_noPAT_noPOS_PEres100_ES0p59_BW2222_PA_17 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/sag_asc_35sl_22 (64x64x35x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/cor_asc_35sl_16 (64x64x35x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_200PFOV_PA_35 (90x180x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p60_BW2222_RL_30 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/cor_desc_36sl_14 (64x64x36x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_p4_noPOS_PEres100_ES0p59_BW2222_AP_32 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres50_ES0p59_BW2222_PA_21 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_INTERP_AP_28 (180x180x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_100POS_PEres100_ES0p59_BW2222_PA_15 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/sag_desc_35sl_23 (64x64x35x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/sag_desc_36sl_20 (64x64x36x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p60_BW2222_LR_31 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/ax_desc_35sl_7 (64x64x35x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW2222_PA_25 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/78PF_noPAT_noPOS_PEres100_ES0p59_BW2222_PA_19 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/cor_desc_35sl_17 (64x64x35x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/58PF_noPAT_noPOS_PEres100_ES0p59_BW2222_AP_16 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/ax_int_35sl_8 (64x64x35x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/cor_int_35sl_18 (64x64x35x2)
CSA slice timing based on 2nd volume, 1st volume corrupted (CMRR bug, range 0..8.63999e+07, TR=3000 ms)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/fMRI_MB_int_26 (86x86x36x2)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW1112_PA_27 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_p2_noPOS_PEres100_ES0p59_BW2222_PA_11 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_noPAT_100POS_PEres100_ES0p59_BW2222_AP_14 (90x90x60x1)
Convert 1 DICOM as /home/user/projects/dcm_qa/Out/noPF_p4_noPOS_PEres100_ES0p59_BW2222_PA_33 (90x90x60x1)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/cor_asc_36sl_13 (64x64x36x2)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/ax_asc_35sl_6 (64x64x35x2)
CSA slice timing based on 2nd volume, 1st volume corrupted (CMRR bug, range 0..4880, TR=3000 ms)
Convert 2 DICOM as /home/user/projects/dcm_qa/Out/fMRI_MB_asc_25 (86x86x36x2)
Conversion required 0.446802 seconds (0.445930 for core code).



Validating JSON files.


/home/user/projects/dcm_qa/Out/58PF_noPAT_noPOS_PEres100_ES0p59_BW2222_AP_16.json  --  Valid.
/home/user/projects/dcm_qa/Out/58PF_noPAT_noPOS_PEres100_ES0p59_BW2222_PA_17.json  --  Valid.
/home/user/projects/dcm_qa/Out/78PF_noPAT_noPOS_PEres100_ES0p59_BW2222_AP_18.json  --  Valid.
/home/user/projects/dcm_qa/Out/78PF_noPAT_noPOS_PEres100_ES0p59_BW2222_PA_19.json  --  Valid.
/home/user/projects/dcm_qa/Out/ax_asc_35sl_6.json  --  Valid.
/home/user/projects/dcm_qa/Out/ax_asc_36sl_11.json  --  Valid.
/home/user/projects/dcm_qa/Out/ax_asc_36sl_9.json  --  Valid.
/home/user/projects/dcm_qa/Out/ax_desc_35sl_7.json  --  Valid.
/home/user/projects/dcm_qa/Out/ax_desc_36sl_10.json  --  Valid.
/home/user/projects/dcm_qa/Out/ax_int_35sl_8.json  --  Valid.
/home/user/projects/dcm_qa/Out/ax_int_36sl_12.json  --  Valid.
/home/user/projects/dcm_qa/Out/cor_asc_35sl_16.json  --  Valid.
/home/user/projects/dcm_qa/Out/cor_asc_36sl_13.json  --  Valid.
/home/user/projects/dcm_qa/Out/cor_desc_35sl_17.json  --  Valid.
/home/user/projects/dcm_qa/Out/cor_desc_36sl_14.json  --  Valid.
/home/user/projects/dcm_qa/Out/cor_int_35sl_18.json  --  Valid.
/home/user/projects/dcm_qa/Out/cor_int_36sl_15.json  --  Valid.
/home/user/projects/dcm_qa/Out/fMRI_MB_asc_25.json  --  Valid.
/home/user/projects/dcm_qa/Out/fMRI_MB_int_26.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_100POS_PEres100_ES0p59_BW2222_AP_14.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_100POS_PEres100_ES0p59_BW2222_PA_15.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_50POS_PEres100_ES0p59_BW2222_AP_12.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_50POS_PEres100_ES0p59_BW2222_PA_13.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_200PFOV_AP_34.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_200PFOV_PA_35.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_AP_8.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_INTERP_AP_28.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_INTERP_PA_29.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p59_BW2222_PA_9.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p60_BW2222_LR_31.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES0p60_BW2222_RL_30.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW1112_AP_26.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW1112_PA_27.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW2222_AP_24.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres100_ES1p00_BW2222_PA_25.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres50_ES0p59_BW2222_AP_20.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres50_ES0p59_BW2222_PA_21.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres75_ES0p59_BW2222_AP_22.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_noPAT_noPOS_PEres75_ES0p59_BW2222_PA_23.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_p2_noPOS_PEres100_ES0p59_BW2222_AP_10.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_p2_noPOS_PEres100_ES0p59_BW2222_PA_11.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_p4_noPOS_PEres100_ES0p59_BW2222_AP_32.json  --  Valid.
/home/user/projects/dcm_qa/Out/noPF_p4_noPOS_PEres100_ES0p59_BW2222_PA_33.json  --  Valid.
/home/user/projects/dcm_qa/Out/sag_asc_35sl_22.json  --  Valid.
/home/user/projects/dcm_qa/Out/sag_asc_36sl_19.json  --  Valid.
/home/user/projects/dcm_qa/Out/sag_desc_35sl_23.json  --  Valid.
/home/user/projects/dcm_qa/Out/sag_desc_36sl_20.json  --  Valid.
/home/user/projects/dcm_qa/Out/sag_int_35sl_24.json  --  Valid.
/home/user/projects/dcm_qa/Out/sag_int_36sl_21.json  --  Valid.



Running command:
diff -x '.*' -br /home/user/projects/dcm_qa/Ref /home/user/projects/dcm_qa/Out -I ConversionSoftwareVersion
Only in /home/user/projects/dcm_qa/Out: fMRI_MB_int_26.json
Only in /home/user/projects/dcm_qa/Out: fMRI_MB_int_26.nii
```
Looks like everything works, however I opened https://github.com/neurolabusc/dcm_qa/issues/9 because two files appeared in the output that weren't included in the original reference set.

Nice job updating the patch.

:+1:

Reviewed-by: rbreslow <rbreslow@users.noreply.github.com>
