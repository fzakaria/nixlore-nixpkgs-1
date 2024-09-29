From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages: update packages, add ru_RU lang, make twentytwentyfour default
Date: Sun, 29 Sep 2024 20:27:24 +0000
Message-ID: <345359.patch.db719292243a@nixpkgs.nixlore.dev>
In-Reply-To: <345359@nixpkgs.nixlore.dev>
References: <345359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345359/commits/db719292243a9507d1b40aca5bb6199d7b9de3d2
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix |  4 +-
 .../wordpress/packages/languages.json         | 18 ++--
 .../web-apps/wordpress/packages/plugins.json  | 98 +++++++++----------
 .../web-apps/wordpress/packages/themes.json   |  6 ++
 .../packages/wordpress-languages.json         |  7 +-
 .../wordpress/packages/wordpress-themes.json  | 11 ++-
 6 files changed, 79 insertions(+), 65 deletions(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 38b5e2c52d89..c0863a3fe7a9 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -154,8 +154,8 @@ let
             (l: warn "setting this option with a list is deprecated"
               listToAttrs (map (p: nameValuePair (p.name or (throw "${p} does not have a name")) p) l))
             (attrsOf path);
-          default = { inherit (pkgs.wordpressPackages.themes) twentytwentythree; };
-          defaultText = literalExpression "{ inherit (pkgs.wordpressPackages.themes) twentytwentythree; }";
+          default = { inherit (pkgs.wordpressPackages.themes) twentytwentyfour; };
+          defaultText = literalExpression "{ inherit (pkgs.wordpressPackages.themes) twentytwentyfour; }";
           description = ''
             Path(s) to respective theme(s) which are copied from the 'theme' directory.
 
diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index db996c40e789..720ed5504bfb 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,20 +1,26 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "1528320",
-    "sha256": "1q1xc9mm7kkja15i8cdwmr2i42hgahfx1ks6llqigfcl2qklsxsq",
+    "rev": "1551261",
+    "sha256": "0d4kxfzvpyp9p4kl7mfhvm2pilh27rbvsd3hv3p0y8hl33r96avb",
     "version": "6.6"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "1531427",
-    "sha256": "1355shvbx130ps0zypa0ff7dnygdf8jsfn8h7y52bv32dbbhrjhy",
+    "rev": "1566738",
+    "sha256": "1x4sxs40fal6qlbj9x8f0wwbji20729l25axcxx62rd98y47llg5",
     "version": "6.6"
   },
   "ro_RO": {
     "path": "ro_RO",
-    "rev": "1533818",
-    "sha256": "1qsyp5w43qxk1c5gjizhl4a224dcad3pz7i8p2yvl4xv0ln94sp1",
+    "rev": "1551215",
+    "sha256": "00i2grjcr7n2bqknff39ar7maz7gk7d17dqrl2p9smlhkj6m1bbp",
+    "version": "6.6"
+  },
+  "ru_RU": {
+    "path": "ru_RU",
+    "rev": "1551262",
+    "sha256": "0d5bdq99h9g6pcs3fw7czb4w4p60cjiizxqlbzan4p1g9056mmbl",
     "version": "6.6"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index dbf602c01571..4698aaee912c 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -24,10 +24,10 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.1.12",
-    "rev": "3139514",
-    "sha256": "02wzrflvrlnzv456zigkh3b31l8rrjs8sc9di1dkcxyh32cw0q9b",
-    "version": "2.1.12"
+    "path": "breeze/tags/2.1.14",
+    "rev": "3150652",
+    "sha256": "1xnha9fm0wmyfr1wcwai9hhrdpxinls3b8g1s156zzvzgf7ir73p",
+    "version": "2.1.14"
   },
   "co-authors-plus": {
     "path": "co-authors-plus/tags/3.6.1",
@@ -60,16 +60,16 @@
     "version": "1.4.0"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/19.0.0",
-    "rev": "3135572",
-    "sha256": "121whl70w6ng08jwkzahyyjxv722wk3rggwgc20fnmzgd1kk3nhh",
-    "version": "19.0.0"
+    "path": "gutenberg/tags/19.3.0",
+    "rev": "3157241",
+    "sha256": "0zgrvyg502i66r63ikfa21rpdss0xy2kc0g3xyqndhcb6cz4qmjg",
+    "version": "19.3.0"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/4.4.0",
-    "rev": "3129246",
-    "sha256": "0lza7vjml88l58g6f8y9rzbf04qgxzxdbvzxn4l54bix773ggakd",
-    "version": "4.4.0"
+    "path": "hcaptcha-for-forms-and-more/tags/4.5.0",
+    "rev": "3143189",
+    "sha256": "13fa34pk5jwm14746sk5lkfcqcaprb426alsp26mmza72il6ai7y",
+    "version": "4.5.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
@@ -84,10 +84,10 @@
     "version": "3.0.2"
   },
   "jetpack": {
-    "path": "jetpack/tags/13.7",
-    "rev": "3131767",
-    "sha256": "0kxbdfb2qddppqp66vcp4a0bfysddgx06x50aax0d8mfgjammkw2",
-    "version": "13.7"
+    "path": "jetpack/tags/13.8.1",
+    "rev": "3149545",
+    "sha256": "0q1zns1i9f5r2zwgd2zdrl85pqbjz2w1rg36f6g5djyr2fk9qqss",
+    "version": "13.8.1"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -102,16 +102,16 @@
     "version": "5.4.0"
   },
   "login-lockdown": {
-    "path": "login-lockdown/tags/2.10",
-    "rev": "3088782",
-    "sha256": "1zm6xfq2xmb4bqb3j272j4majywfa5zqs4ms7lwygmb3s74980bm",
-    "version": "2.10"
+    "path": "login-lockdown/tags/2.11",
+    "rev": "3114570",
+    "sha256": "11zr6k57rmbmz078ns37w81mvy15kniyr7jakajl23n3qnr0hivy",
+    "version": "2.11"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/4.51.1",
-    "rev": "3097471",
-    "sha256": "0107v98nkaqlar5igxcllrvm10ac2zrn0j5j03xwk48b933y9d7h",
-    "version": "4.51.1"
+    "path": "mailpoet/tags/5.2.2",
+    "rev": "3156795",
+    "sha256": "1lhigi3nh52qi5m3qd7xvj0sv2ny7ixzr78nn4hk0lis0iryzzxc",
+    "version": "5.2.2"
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/trunk",
@@ -145,8 +145,8 @@
   },
   "surge": {
     "path": "surge/tags/1.1.0",
-    "rev": "3030901",
-    "sha256": "1bg99gsxv32l62pv0n2pq0384ggk2p154pg79yxiwnab2mrrs8j2",
+    "rev": "3146952",
+    "sha256": "16p75r1qcr4m1gajgw3bmpk3pvkpmrz3sh6pvi775hgs594f4vhc",
     "version": "1.1.0"
   },
   "tc-custom-javascript": {
@@ -156,10 +156,10 @@
     "version": "1.2.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/5.13.1",
-    "rev": "3130708",
-    "sha256": "01hzymnr1pyiq1gr1w783fz7xk4c4hak2vn2qcfhxh6jdbb2p7b7",
-    "version": "5.13.1"
+    "path": "webp-converter-for-media/tags/6.1.0",
+    "rev": "3151571",
+    "sha256": "1s32hnq9ycb0x70m6l29sx6bhlyn9kq5sygrywb8pyq686zrhvwk",
+    "version": "6.1.0"
   },
   "webp-express": {
     "path": "webp-express/tags/0.25.9",
@@ -168,10 +168,10 @@
     "version": "0.25.9"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/23.3",
-    "rev": "3137992",
-    "sha256": "0fhyjb7ncplicn6y4xpjs0hsi5c1hzy3kdbvsixyhx95ca67wnz4",
-    "version": "23.3"
+    "path": "wordpress-seo/tags/23.5",
+    "rev": "3156663",
+    "sha256": "1fh9wlisil8g08na6i9p3p5xn95cizf6q1g0srq2cqrivh0vkhhj",
+    "version": "23.5"
   },
   "worker": {
     "path": "worker/tags/4.9.20",
@@ -186,10 +186,10 @@
     "version": "2.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.3.0",
-    "rev": "3137836",
-    "sha256": "1zkd6smayrxp504nh5ak5d526jmhkvf95ydy03q2xvr02fn5rdrm",
-    "version": "1.3.0"
+    "path": "wp-fastest-cache/tags/1.3.1",
+    "rev": "3156327",
+    "sha256": "18dm6pmj0y2a40c1vn7v6iq90nv5549cmwp9z37dvrrgdanb68ck",
+    "version": "1.3.1"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.22",
@@ -210,15 +210,15 @@
     "version": "4.1.1"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/14.9.4",
-    "rev": "3134056",
-    "sha256": "1bjm3n2w7cfxnqz8p8w0svwnkvm1rkw9m85z1vkksbwrdhbyk6qz",
-    "version": "14.9.4"
+    "path": "wp-statistics/tags/14.10.1",
+    "rev": "3150122",
+    "sha256": "0mh3h71bp15zimy980hi681n608is536p1r4sbna5i65lwh8qq32",
+    "version": "14.10.1"
   },
   "wp-swiper": {
-    "path": "wp-swiper/trunk",
-    "rev": "3130620",
-    "sha256": "1kn1piv7siqzhafqw4hjsc7n98j05zany1gvpbg0h5gjk40n3anm",
+    "path": "wp-swiper/tags/1.1.13",
+    "rev": "3148131",
+    "sha256": "1vqhd42wb2v72ynsr38i8vzsfz2bkh7vhswpdz5miykwrqp3sr8a",
     "version": "1.1.13"
   },
   "wp-user-avatars": {
@@ -228,9 +228,9 @@
     "version": "1.4.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/1.9.0.4",
-    "rev": "3140326",
-    "sha256": "0qix61wxsxgcrkrwwrc1chzb54bryc2j7qiv66afsixcfwcsbglc",
-    "version": "1.9.0.4"
+    "path": "wpforms-lite/tags/1.9.1.2",
+    "rev": "3158924",
+    "sha256": "00mbg73zplhdj7r8691lbfhwd6fcybk5mgps5cfhbib0iqwhmqg0",
+    "version": "1.9.1.2"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index de8b34eba220..ceabf40ce95c 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -11,6 +11,12 @@
     "sha256": "0y9r1jhlbr4bxhv0a73kgkg6klgg05l6iy3shhkp130s3hlkhfg1",
     "version": "2.7"
   },
+  "twentytwentyfour": {
+    "path": "twentytwentyfour/1.2",
+    "rev": "235025",
+    "sha256": "16d7sgpcw9hkih5ji9h5wc9pv5nw0rv0q5glv6iq8k9mbms3295w",
+    "version": "1.2"
+  },
   "twentytwentyone": {
     "path": "twentytwentyone/2.3",
     "rev": "235022",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json
index 2c6fa9785c8b..7ae24f9e43f9 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json
@@ -1,5 +1,6 @@
 {
-  "de_DE": "gpl2Plus"
-, "fr_FR": "gpl2Plus"
-, "ro_RO": "gpl2Plus"
+  "de_DE": "gpl2Plus",
+  "fr_FR": "gpl2Plus",
+  "ro_RO": "gpl2Plus",
+  "ru_RU": "gpl2Plus"
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-themes.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-themes.json
index b41c2f18f816..662191bd705a 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-themes.json
@@ -1,7 +1,8 @@
 {
-  "twentynineteen": "gpl2Plus"
-, "twentytwenty": "gpl2Plus"
-, "twentytwentytwo": "gpl2Plus"
-, "twentytwentyone": "gpl2Plus"
-, "twentytwentythree": "gpl2Plus"
+  "twentynineteen": "gpl2Plus",
+  "twentytwenty": "gpl2Plus",
+  "twentytwentyone": "gpl2Plus",
+  "twentytwentytwo": "gpl2Plus",
+  "twentytwentythree": "gpl2Plus",
+  "twentytwentyfour": "gpl2Plus"
 }
