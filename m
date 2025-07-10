From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genei-fonts: init
Date: Thu, 10 Jul 2025 15:28:29 +0000
Message-ID: <424024.c3057932699@nixpkgs.nixlore.dev>
In-Reply-To: <424024@nixpkgs.nixlore.dev>
References: <424024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424024#issuecomment-3057932699
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry `installPhase` was wrong. Now it should be working:

```shell
$ nix build .#genei-fonts.full && tree $(nix eval .#genei-fonts.full.outPath --raw)
warning: Git tree '/home/z/ghq/github.com/34j/nixpkgs' is dirty
warning: Git tree '/home/z/ghq/github.com/34j/nixpkgs' is dirty
/nix/store/j50cwpsnws6zs454ncnawmy36n2z3242-full
└── share
    ├── doc
    │   ├── genei-antique
    │   │   ├── OFLicense.txt -> /nix/store/0s2rapdicwriwf4qidzqzbv240f018qj-antique-5.1/share/doc/genei-antique/OFLicense.txt
    │   │   └── readme_説明書.txt -> /nix/store/0s2rapdicwriwf4qidzqzbv240f018qj-antique-5.1/share/doc/genei-antique/readme_説明書.txt
    │   ├── genei-bizenantique
    │   │   ├── OFLicense.txt -> /nix/store/74fd24qaf0fyqih0i2fx8cys3ll9xrjm-bizenantique-1.0/share/doc/genei-bizenantique/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/74fd24qaf0fyqih0i2fx8cys3ll9xrjm-bizenantique-1.0/share/doc/genei-bizenantique/readme_\311\323\373\245\305\346.txt
    │   ├── genei-brice
    │   │   ├── OFLicense.txt -> /nix/store/aip2pwf0rl7wx3kryfvl2k689cm2qwaq-brice-1.1/share/doc/genei-brice/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/aip2pwf0rl7wx3kryfvl2k689cm2qwaq-brice-1.1/share/doc/genei-brice/readme_\311\323\373\245\305\346.txt
    │   ├── genei-chikumin
    │   │   ├── OFLicense.txt -> /nix/store/csrgjrqm7n3ds3p9y1z9f6v39iqpily6-chikumin-3.1a/share/doc/genei-chikumin/OFLicense.txt
    │   │   └── readme_説明書.txt -> /nix/store/csrgjrqm7n3ds3p9y1z9f6v39iqpily6-chikumin-3.1a/share/doc/genei-chikumin/readme_説明書.txt
    │   ├── genei-eimgothic
    │   │   ├── OFLicense.txt -> /nix/store/zw0pzwrksvx61av47xpm0ywhc4iz47c7-eimgothic-2.0/share/doc/genei-eimgothic/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/zw0pzwrksvx61av47xpm0ywhc4iz47c7-eimgothic-2.0/share/doc/genei-eimgothic/readme_\311\323\373\245\305\346.txt
    │   ├── genei-gothicall
    │   │   ├── LICENSE.txt -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/doc/genei-gothicall/LICENSE.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/doc/genei-gothicall/readme_\311\323\373\245\305\346.txt
    │   ├── genei-gothickl
    │   │   ├── LICENSE.txt -> /nix/store/a62nh339c9ypg8brbv0xwp224zi2brli-gothickl-1.3/share/doc/genei-gothickl/LICENSE.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/a62nh339c9ypg8brbv0xwp224zi2brli-gothickl-1.3/share/doc/genei-gothickl/readme_\311\323\373\245\305\346.txt
    │   ├── genei-kiwamigo
    │   │   ├── OFLicense.txt -> /nix/store/scf51j1spqxs44q7jkhcdcl1ify9aax9-kiwamigo-1.2/share/doc/genei-kiwamigo/OFLicense.txt
    │   │   └── readme_説明書.txt -> /nix/store/scf51j1spqxs44q7jkhcdcl1ify9aax9-kiwamigo-1.2/share/doc/genei-kiwamigo/readme_説明書.txt
    │   ├── genei-koburimin
    │   │   ├── LICENSE.txt -> /nix/store/cd2ibwnfhfl6zw851ad7lkl3in8rw9jz-koburimin-6.1a/share/doc/genei-koburimin/LICENSE.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/cd2ibwnfhfl6zw851ad7lkl3in8rw9jz-koburimin-6.1a/share/doc/genei-koburimin/readme_\311\323\373\245\305\346.txt
    │   ├── genei-latin
    │   │   ├── LICENSE.txt -> /nix/store/qmwxj96ccjk006yyviazpd21q4d7vbdv-latin-2.1/share/doc/genei-latin/LICENSE.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/qmwxj96ccjk006yyviazpd21q4d7vbdv-latin-2.1/share/doc/genei-latin/readme_\311\323\373\245\305\346.txt
    │   ├── genei-monogothic
    │   │   ├── OFLicense.txt -> /nix/store/ps0dmb5xlj3y9rfyl240g06da0cx670z-monogothic-1.0/share/doc/genei-monogothic/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/ps0dmb5xlj3y9rfyl240g06da0cx670z-monogothic-1.0/share/doc/genei-monogothic/readme_\311\323\373\245\305\346.txt
    │   ├── genei-nombre
    │   │   ├── OFLicense.txt -> /nix/store/z19bqi7mmi1nh347ay99wn1vm5sf8cfl-nombre-2.0/share/doc/genei-nombre/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/z19bqi7mmi1nh347ay99wn1vm5sf8cfl-nombre-2.0/share/doc/genei-nombre/readme_\311\323\373\245\305\346.txt
    │   ├── genei-nugothic-eb
    │   │   ├── OFLicense.txt -> /nix/store/4616kam8csxc50slsrhn6v7h4hcb8idr-nugothic-eb-1.1/share/doc/genei-nugothic-eb/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/4616kam8csxc50slsrhn6v7h4hcb8idr-nugothic-eb-1.1/share/doc/genei-nugothic-eb/readme_\311\323\373\245\305\346.txt
    │   ├── genei-pople
    │   │   ├── OFLicense.txt -> /nix/store/0jmsx2vjkhcy33326xh3jy5lxg0jpilr-pople-1.0/share/doc/genei-pople/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/0jmsx2vjkhcy33326xh3jy5lxg0jpilr-pople-1.0/share/doc/genei-pople/readme_\311\323\373\245\305\346.txt
    │   ├── genei-romannotes
    │   │   ├── LICENSE.txt -> /nix/store/bsq4y9px3qrnn5zl1nabcsigm10mzjn9-romannotes-1.0/share/doc/genei-romannotes/LICENSE.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/bsq4y9px3qrnn5zl1nabcsigm10mzjn9-romannotes-1.0/share/doc/genei-romannotes/readme_\311\323\373\245\305\346.txt
    │   ├── genei-satsukigendaimincho
    │   │   ├── OFLicense.txt -> /nix/store/jzc4x94rfllapf9372sf1lkh37p66vv3-satsukigendaimincho-1.04/share/doc/genei-satsukigendaimincho/OFLicense.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/jzc4x94rfllapf9372sf1lkh37p66vv3-satsukigendaimincho-1.04/share/doc/genei-satsukigendaimincho/readme_\311\323\373\245\305\346.txt
    │   ├── genei-togemarugothic
    │   │   ├── OFL.txt -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/doc/genei-togemarugothic/OFL.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/doc/genei-togemarugothic/readme_\311\323\373\245\305\346.txt
    │   ├── genei-universans
    │   │   ├── OFL.txt -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/doc/genei-universans/OFL.txt
    │   │   └── readme_\311\323\373\245\305\346.txt -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/doc/genei-universans/readme_\311\323\373\245\305\346.txt
    │   └── genei-webhonmon
    │       ├── OFLicense.txt -> /nix/store/nwk66z57irjp0g84jk2h54mzsp2lmpml-webhonmon-1.0/share/doc/genei-webhonmon/OFLicense.txt
    │       ├── readme.txt -> /nix/store/nwk66z57irjp0g84jk2h54mzsp2lmpml-webhonmon-1.0/share/doc/genei-webhonmon/readme.txt
    │       └── unicode-range.txt -> /nix/store/nwk66z57irjp0g84jk2h54mzsp2lmpml-webhonmon-1.0/share/doc/genei-webhonmon/unicode-range.txt
    └── fonts
        ├── opentype
        │   ├── GenEiBrice.otf -> /nix/store/aip2pwf0rl7wx3kryfvl2k689cm2qwaq-brice-1.1/share/fonts/opentype/GenEiBrice.otf
        │   ├── GenEiGothicN-Bold.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicN-Bold.otf
        │   ├── GenEiGothicN-ExtraLigh.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicN-ExtraLigh.otf
        │   ├── GenEiGothicN-H-KL.otf -> /nix/store/a62nh339c9ypg8brbv0xwp224zi2brli-gothickl-1.3/share/fonts/opentype/GenEiGothicN-H-KL.otf
        │   ├── GenEiGothicN-Heavy.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicN-Heavy.otf
        │   ├── GenEiGothicN-Ligh.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicN-Ligh.otf
        │   ├── GenEiGothicN-Regular.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicN-Regular.otf
        │   ├── GenEiGothicN-SemiBold.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicN-SemiBold.otf
        │   ├── GenEiGothicN-SemiLight.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicN-SemiLight.otf
        │   ├── GenEiGothicN-U-KL.otf -> /nix/store/a62nh339c9ypg8brbv0xwp224zi2brli-gothickl-1.3/share/fonts/opentype/GenEiGothicN-U-KL.otf
        │   ├── GenEiGothicP-Bold.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicP-Bold.otf
        │   ├── GenEiGothicP-ExtraLight.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicP-ExtraLight.otf
        │   ├── GenEiGothicP-H-KL.otf -> /nix/store/a62nh339c9ypg8brbv0xwp224zi2brli-gothickl-1.3/share/fonts/opentype/GenEiGothicP-H-KL.otf
        │   ├── GenEiGothicP-Heavy.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicP-Heavy.otf
        │   ├── GenEiGothicP-Light.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicP-Light.otf
        │   ├── GenEiGothicP-Regular.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicP-Regular.otf
        │   ├── GenEiGothicP-SemiBold.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicP-SemiBold.otf
        │   ├── GenEiGothicP-SemiLight.otf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/opentype/GenEiGothicP-SemiLight.otf
        │   ├── GenEiRomanNotes-W9.otf -> /nix/store/bsq4y9px3qrnn5zl1nabcsigm10mzjn9-romannotes-1.0/share/fonts/opentype/GenEiRomanNotes-W9.otf
        │   ├── GenEiUniverSans-B.otf -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/fonts/opentype/GenEiUniverSans-B.otf
        │   ├── GenEiUniverSans-Bk.otf -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/fonts/opentype/GenEiUniverSans-Bk.otf
        │   ├── GenEiUniverSans-H.otf -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/fonts/opentype/GenEiUniverSans-H.otf
        │   ├── GenEiUniverSans-L.otf -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/fonts/opentype/GenEiUniverSans-L.otf
        │   ├── GenEiUniverSans-R.otf -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/fonts/opentype/GenEiUniverSans-R.otf
        │   ├── GenEiUniverSans-SB.otf -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/fonts/opentype/GenEiUniverSans-SB.otf
        │   └── GenEiUniverSans-SL.otf -> /nix/store/w4swplf6slpvxaliqs6y4xkkjw56nd36-universans-1.1/share/fonts/opentype/GenEiUniverSans-SL.otf
        └── truetype
            ├── BIZenAntique-Bold.ttf -> /nix/store/74fd24qaf0fyqih0i2fx8cys3ll9xrjm-bizenantique-1.0/share/fonts/truetype/BIZenAntique-Bold.ttf
            ├── GenEiAntiqueNv5-M.ttf -> /nix/store/0s2rapdicwriwf4qidzqzbv240f018qj-antique-5.1/share/fonts/truetype/GenEiAntiqueNv5-M.ttf
            ├── GenEiAntiquePv5-M.ttf -> /nix/store/0s2rapdicwriwf4qidzqzbv240f018qj-antique-5.1/share/fonts/truetype/GenEiAntiquePv5-M.ttf
            ├── GenEiChikugoMin3-R.ttf -> /nix/store/csrgjrqm7n3ds3p9y1z9f6v39iqpily6-chikumin-3.1a/share/fonts/truetype/GenEiChikugoMin3-R.ttf
            ├── GenEiGothicM-Bold.ttf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/truetype/GenEiGothicM-Bold.ttf
            ├── GenEiGothicM-ExtraLight.ttf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/truetype/GenEiGothicM-ExtraLight.ttf
            ├── GenEiGothicM-Heavy.ttf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/truetype/GenEiGothicM-Heavy.ttf
            ├── GenEiGothicM-Light.ttf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/truetype/GenEiGothicM-Light.ttf
            ├── GenEiGothicM-Regular.ttf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/truetype/GenEiGothicM-Regular.ttf
            ├── GenEiGothicM-SemiBold.ttf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/truetype/GenEiGothicM-SemiBold.ttf
            ├── GenEiGothicM-SemiLight.ttf -> /nix/store/6i6qxs5jc0sp71r29smihjzpxzr6gw1x-gothicall-1.1a/share/fonts/truetype/GenEiGothicM-SemiLight.ttf
            ├── GenEiKiwamiGo.ttf -> /nix/store/scf51j1spqxs44q7jkhcdcl1ify9aax9-kiwamigo-1.2/share/fonts/truetype/GenEiKiwamiGo.ttf
            ├── GenEiLateGoN_v2.ttf -> /nix/store/cd2ibwnfhfl6zw851ad7lkl3in8rw9jz-koburimin-6.1a/share/fonts/truetype/GenEiLateGoN_v2.ttf
            ├── GenEiLateGoP_v2.ttf -> /nix/store/cd2ibwnfhfl6zw851ad7lkl3in8rw9jz-koburimin-6.1a/share/fonts/truetype/GenEiLateGoP_v2.ttf
            ├── GenEiLateMinN_v2.ttf -> /nix/store/cd2ibwnfhfl6zw851ad7lkl3in8rw9jz-koburimin-6.1a/share/fonts/truetype/GenEiLateMinN_v2.ttf
            ├── GenEiLateMinP_v2.ttf -> /nix/store/cd2ibwnfhfl6zw851ad7lkl3in8rw9jz-koburimin-6.1a/share/fonts/truetype/GenEiLateMinP_v2.ttf
            ├── GenEiMGothic2-Black.ttf -> /nix/store/zw0pzwrksvx61av47xpm0ywhc4iz47c7-eimgothic-2.0/share/fonts/truetype/GenEiMGothic2-Black.ttf
            ├── GenEiMGothic2-Bold.ttf -> /nix/store/zw0pzwrksvx61av47xpm0ywhc4iz47c7-eimgothic-2.0/share/fonts/truetype/GenEiMGothic2-Bold.ttf
            ├── GenEiMGothic2-Heavy.ttf -> /nix/store/zw0pzwrksvx61av47xpm0ywhc4iz47c7-eimgothic-2.0/share/fonts/truetype/GenEiMGothic2-Heavy.ttf
            ├── GenEiMGothic2-Medium.ttf -> /nix/store/zw0pzwrksvx61av47xpm0ywhc4iz47c7-eimgothic-2.0/share/fonts/truetype/GenEiMGothic2-Medium.ttf
            ├── GenEiMGothic2-Regular.ttf -> /nix/store/zw0pzwrksvx61av47xpm0ywhc4iz47c7-eimgothic-2.0/share/fonts/truetype/GenEiMGothic2-Regular.ttf
            ├── GenEiMonoCode-Bold.ttf -> /nix/store/ps0dmb5xlj3y9rfyl240g06da0cx670z-monogothic-1.0/share/fonts/truetype/GenEiMonoCode-Bold.ttf
            ├── GenEiMonoCode-Regular.ttf -> /nix/store/ps0dmb5xlj3y9rfyl240g06da0cx670z-monogothic-1.0/share/fonts/truetype/GenEiMonoCode-Regular.ttf
            ├── GenEiMonoGothic-Bold.ttf -> /nix/store/ps0dmb5xlj3y9rfyl240g06da0cx670z-monogothic-1.0/share/fonts/truetype/GenEiMonoGothic-Bold.ttf
            ├── GenEiMonoGothic-Regular.ttf -> /nix/store/ps0dmb5xlj3y9rfyl240g06da0cx670z-monogothic-1.0/share/fonts/truetype/GenEiMonoGothic-Regular.ttf
            ├── GenEiNombre-Roman.ttf -> /nix/store/z19bqi7mmi1nh347ay99wn1vm5sf8cfl-nombre-2.0/share/fonts/truetype/GenEiNombre-Roman.ttf
            ├── GenEiNombre-Venice.ttf -> /nix/store/z19bqi7mmi1nh347ay99wn1vm5sf8cfl-nombre-2.0/share/fonts/truetype/GenEiNombre-Venice.ttf
            ├── GenEiNuGothic-EB.ttf -> /nix/store/4616kam8csxc50slsrhn6v7h4hcb8idr-nugothic-eb-1.1/share/fonts/truetype/GenEiNuGothic-EB.ttf
            ├── GenEiPOPle-Bk.ttf -> /nix/store/0jmsx2vjkhcy33326xh3jy5lxg0jpilr-pople-1.0/share/fonts/truetype/GenEiPOPle-Bk.ttf
            ├── GenEiPOPlePw-Bk.ttf -> /nix/store/0jmsx2vjkhcy33326xh3jy5lxg0jpilr-pople-1.0/share/fonts/truetype/GenEiPOPlePw-Bk.ttf
            ├── GenEiWebHonmon-B.ttf -> /nix/store/nwk66z57irjp0g84jk2h54mzsp2lmpml-webhonmon-1.0/share/fonts/truetype/GenEiWebHonmon-B.ttf
            ├── GenEiWebHonmon-R.ttf -> /nix/store/nwk66z57irjp0g84jk2h54mzsp2lmpml-webhonmon-1.0/share/fonts/truetype/GenEiWebHonmon-R.ttf
            ├── SatsukiGendaiMincho-M.ttf -> /nix/store/jzc4x94rfllapf9372sf1lkh37p66vv3-satsukigendaimincho-1.04/share/fonts/truetype/SatsukiGendaiMincho-M.ttf
            ├── TogeMaruGothic-200-Thin.ttf -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/fonts/truetype/TogeMaruGothic-200-Thin.ttf
            ├── TogeMaruGothic-300-Light.ttf -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/fonts/truetype/TogeMaruGothic-300-Light.ttf
            ├── TogeMaruGothic-400-Regular.ttf -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/fonts/truetype/TogeMaruGothic-400-Regular.ttf
            ├── TogeMaruGothic-600-Medium.ttf -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/fonts/truetype/TogeMaruGothic-600-Medium.ttf
            ├── TogeMaruGothic-700-Bold.ttf -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/fonts/truetype/TogeMaruGothic-700-Bold.ttf
            ├── TogeMaruGothic-800-Heavy.ttf -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/fonts/truetype/TogeMaruGothic-800-Heavy.ttf
            └── TogeMaruGothic-900-Black.ttf -> /nix/store/rz746q45whqywgz1a7k6fpz6ki00r5s8-togemarugothic-1.0/share/fonts/truetype/TogeMaruGothic-900-Black.ttf

25 directories, 105 files
```
