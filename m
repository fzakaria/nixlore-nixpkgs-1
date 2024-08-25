From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.wp-import-export-lite: init at 3.9.27; wordpressPackages: update
Date: Sun, 25 Aug 2024 17:28:29 +0000
Message-ID: <337301.patch.26e626b91012@nixpkgs.nixlore.dev>
In-Reply-To: <337301@nixpkgs.nixlore.dev>
References: <337301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337301/commits/26e626b91012675428529490511cd0bff923577b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wordpress/packages/languages.json         |  18 +--
 .../web-apps/wordpress/packages/plugins.json  | 134 +++++++++---------
 .../web-apps/wordpress/packages/themes.json   |  40 +++---
 .../wordpress/packages/wordpress-plugins.json |   1 +
 4 files changed, 100 insertions(+), 93 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index d2ca31b5af30..db996c40e789 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,20 +1,20 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "1436223",
-    "sha256": "0yc9h1c5pqqy7n3x5ss9vxizb1qyalx2srnwkfnhgl0f103ry7hc",
-    "version": "6.5"
+    "rev": "1528320",
+    "sha256": "1q1xc9mm7kkja15i8cdwmr2i42hgahfx1ks6llqigfcl2qklsxsq",
+    "version": "6.6"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "1436240",
-    "sha256": "014n9zk6adlzk2ayd5f5hm97ybn8b5l5h589576hsmv30crivqsq",
-    "version": "6.5"
+    "rev": "1531427",
+    "sha256": "1355shvbx130ps0zypa0ff7dnygdf8jsfn8h7y52bv32dbbhrjhy",
+    "version": "6.6"
   },
   "ro_RO": {
     "path": "ro_RO",
-    "rev": "1436218",
-    "sha256": "15issr2hnq9fci7kkw42aqqxj5vq154v91xy6mhppp2079g93c63",
-    "version": "6.5"
+    "rev": "1533818",
+    "sha256": "1qsyp5w43qxk1c5gjizhl4a224dcad3pz7i8p2yvl4xv0ln94sp1",
+    "version": "6.6"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index fb72b5304309..dbf602c01571 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -6,10 +6,10 @@
     "version": "2.4.6"
   },
   "akismet": {
-    "path": "akismet/tags/5.3.2",
-    "rev": "3095776",
-    "sha256": "0qjn2v4hq9259pbncambxzlqywvwgcc9nbz8nqi6rj1m3za4vpyv",
-    "version": "5.3.2"
+    "path": "akismet/tags/5.3.3",
+    "rev": "3131091",
+    "sha256": "0bjsln3ybnrwmiqz9j363d7bzas3h1znjlxbclqkm38h91x7vbc7",
+    "version": "5.3.3"
   },
   "antispam-bee": {
     "path": "antispam-bee/tags/2.11.6",
@@ -24,10 +24,10 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.1.9",
-    "rev": "3097827",
-    "sha256": "1az7p8zbcxl50swir8jqbcfp07ibkn225x0rc69sc38shsl7aaqv",
-    "version": "2.1.9"
+    "path": "breeze/tags/2.1.12",
+    "rev": "3139514",
+    "sha256": "02wzrflvrlnzv456zigkh3b31l8rrjs8sc9di1dkcxyh32cw0q9b",
+    "version": "2.1.12"
   },
   "co-authors-plus": {
     "path": "co-authors-plus/tags/3.6.1",
@@ -42,10 +42,10 @@
     "version": "3.2.1"
   },
   "cookie-notice": {
-    "path": "cookie-notice/tags/2.4.16",
-    "rev": "3062780",
-    "sha256": "0fiskqj229r9ymnhr7h1z7snyhbv3ka3lp1ysbdyl631l992lwnc",
-    "version": "2.4.16"
+    "path": "cookie-notice/tags/2.4.18",
+    "rev": "3134111",
+    "sha256": "110g3jizsyy42vrzvhhzfdnvw6gx2vv2yn2kjgy3sspphzz0vdg8",
+    "version": "2.4.18"
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
@@ -60,16 +60,16 @@
     "version": "1.4.0"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/18.5.0",
-    "rev": "3098391",
-    "sha256": "16hxrm1pp44jnbnzg6rsx2wm6rbfcfyrxvaam41qvf5s9kdnds0j",
-    "version": "18.5.0"
+    "path": "gutenberg/tags/19.0.0",
+    "rev": "3135572",
+    "sha256": "121whl70w6ng08jwkzahyyjxv722wk3rggwgc20fnmzgd1kk3nhh",
+    "version": "19.0.0"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/4.2.1",
-    "rev": "3098902",
-    "sha256": "0asfkd63zy6cpg3f8lg3l3cdfnlxsg6lnw2sqbcn267jdijqal51",
-    "version": "4.2.1"
+    "path": "hcaptcha-for-forms-and-more/tags/4.4.0",
+    "rev": "3129246",
+    "sha256": "0lza7vjml88l58g6f8y9rzbf04qgxzxdbvzxn4l54bix773ggakd",
+    "version": "4.4.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
@@ -84,10 +84,10 @@
     "version": "3.0.2"
   },
   "jetpack": {
-    "path": "jetpack/tags/13.5",
-    "rev": "3098116",
-    "sha256": "12m9jyrxfpq7v7ydgp2kvn7s28s6gx0mzc9fihd1fddinvyjihqs",
-    "version": "13.5"
+    "path": "jetpack/tags/13.7",
+    "rev": "3131767",
+    "sha256": "0kxbdfb2qddppqp66vcp4a0bfysddgx06x50aax0d8mfgjammkw2",
+    "version": "13.7"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -96,10 +96,10 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.2.6",
-    "rev": "3065055",
-    "sha256": "1bhw5wvv722qm5a47ia2g5laj5fxr0yw61ajq03qbp0jpqry3slf",
-    "version": "5.2.6"
+    "path": "lightbox-photoswipe/tags/5.4.0",
+    "rev": "3133682",
+    "sha256": "0igbq8s67id7403yrcg1b0bfwrils9fws0d3w6mr1jq3n8mi9wns",
+    "version": "5.4.0"
   },
   "login-lockdown": {
     "path": "login-lockdown/tags/2.10",
@@ -115,20 +115,20 @@
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/trunk",
-    "rev": "3089082",
-    "sha256": "04li9jl0b6mf16n7619jnls20wd9ix0ggpsqkpm5s11jpwbnc9n6",
-    "version": "2.8"
+    "rev": "3126978",
+    "sha256": "1xrr7ddriagd8hh6f0n9bkfqsc32rvzb9prbrh1r1k6qr84z0pi6",
+    "version": "2.12"
   },
   "opengraph": {
-    "path": "opengraph/tags/1.11.3",
-    "rev": "3097574",
-    "sha256": "1g9lv3ffbcf2bcbwjfczry4wjzrmvpbilymhs15vx2ysjhh7jqgv",
-    "version": "1.11.3"
+    "path": "opengraph/tags/1.12.1",
+    "rev": "3120032",
+    "sha256": "12gq0dvnlng759bnkmqw83dp3ygy4zk0l5prpgbjpzw2z6dy1jq3",
+    "version": "1.12.1"
   },
   "simple-login-captcha": {
     "path": "simple-login-captcha/tags/1.3.6",
-    "rev": "3061970",
-    "sha256": "0fxvx71ncxd2gypfcl86s56qy93npw2jmzl06f6zdvrk48644f0z",
+    "rev": "3122028",
+    "sha256": "0j2gda5zsi48ra1w57v06ygyng438kjpaq67hb11mpzz8a7s0vav",
     "version": "1.3.6"
   },
   "simple-mastodon-verification": {
@@ -156,10 +156,10 @@
     "version": "1.2.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/5.12.5",
-    "rev": "3096305",
-    "sha256": "0v8a06na42la16gq6m1mfjglnggdxpy9qnfc20xr0wi2qv5xnwf8",
-    "version": "5.12.5"
+    "path": "webp-converter-for-media/tags/5.13.1",
+    "rev": "3130708",
+    "sha256": "01hzymnr1pyiq1gr1w783fz7xk4c4hak2vn2qcfhxh6jdbb2p7b7",
+    "version": "5.13.1"
   },
   "webp-express": {
     "path": "webp-express/tags/0.25.9",
@@ -168,10 +168,10 @@
     "version": "0.25.9"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/22.8",
-    "rev": "3093688",
-    "sha256": "14by3h0wk4xjh78pgsvwb9j791viky5w8h78frw905d3azhv8jnj",
-    "version": "22.8"
+    "path": "wordpress-seo/tags/23.3",
+    "rev": "3137992",
+    "sha256": "0fhyjb7ncplicn6y4xpjs0hsi5c1hzy3kdbvsixyhx95ca67wnz4",
+    "version": "23.3"
   },
   "worker": {
     "path": "worker/tags/4.9.20",
@@ -186,10 +186,10 @@
     "version": "2.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.2.7",
-    "rev": "3091143",
-    "sha256": "1drmm1badk8wgqs0r3pl47fl5hsc883llcaxgsppyv4x1mzvnwi2",
-    "version": "1.2.7"
+    "path": "wp-fastest-cache/tags/1.3.0",
+    "rev": "3137836",
+    "sha256": "1zkd6smayrxp504nh5ak5d526jmhkvf95ydy03q2xvr02fn5rdrm",
+    "version": "1.3.0"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.22",
@@ -197,23 +197,29 @@
     "sha256": "0zgn3pg2zhqqv89rl6pqwd3p3hvspsnn47iab7xw0d79nby0nh7c",
     "version": "2.0.22"
   },
+  "wp-import-export-lite": {
+    "path": "wp-import-export-lite/trunk",
+    "rev": "3051446",
+    "sha256": "1dpb930kx09jhqzdkg683vy237pnq4hfls4hlszm5spnyfsq1z46",
+    "version": "3.9.27"
+  },
   "wp-mail-smtp": {
-    "path": "wp-mail-smtp/tags/4.0.1",
-    "rev": "3043224",
-    "sha256": "0hvcigsmlwgjnv7ha6zrj3n9yhxyak5r3937m3dp0whsl7ci0qw9",
-    "version": "4.0.1"
+    "path": "wp-mail-smtp/tags/4.1.1",
+    "rev": "3136142",
+    "sha256": "1a4qv43fyxkvjhskgbszmi75i67ymsl02qg1da73d75px3kkmxjw",
+    "version": "4.1.1"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/14.7.2",
-    "rev": "3096387",
-    "sha256": "15gccsdw8g1d3np6xl7bzq89ydx0qkv1qxzj62r0cglzlnphli8b",
-    "version": "14.7.2"
+    "path": "wp-statistics/tags/14.9.4",
+    "rev": "3134056",
+    "sha256": "1bjm3n2w7cfxnqz8p8w0svwnkvm1rkw9m85z1vkksbwrdhbyk6qz",
+    "version": "14.9.4"
   },
   "wp-swiper": {
     "path": "wp-swiper/trunk",
-    "rev": "3093150",
-    "sha256": "1apbl3vgb996n2la15iyv0z9xfn0axcjkn721fxvi2l0bar9kmcy",
-    "version": "1.1.10"
+    "rev": "3130620",
+    "sha256": "1kn1piv7siqzhafqw4hjsc7n98j05zany1gvpbg0h5gjk40n3anm",
+    "version": "1.1.13"
   },
   "wp-user-avatars": {
     "path": "wp-user-avatars/trunk",
@@ -222,9 +228,9 @@
     "version": "1.4.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/1.8.8.3",
-    "rev": "3077484",
-    "sha256": "03glhjxsrw6n884qkxrizbs6i4d7b1bl9m2zj7f32p0bq466hm6r",
-    "version": "1.8.8.3"
+    "path": "wpforms-lite/tags/1.9.0.4",
+    "rev": "3140326",
+    "sha256": "0qix61wxsxgcrkrwwrc1chzb54bryc2j7qiv66afsixcfwcsbglc",
+    "version": "1.9.0.4"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index a9e5e53f14bb..de8b34eba220 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -1,32 +1,32 @@
 {
   "twentynineteen": {
-    "path": "twentynineteen/2.8",
-    "rev": "223028",
-    "sha256": "0mw74ww2am6gi2m7vvn44g99y3l7scwahhdni6fh0m858r81fx09",
-    "version": "2.8"
+    "path": "twentynineteen/2.9",
+    "rev": "235020",
+    "sha256": "0980471ha06dj5kcwij7rmrg2dr0cj53r72qym4sqzyfj0aj1lkx",
+    "version": "2.9"
   },
   "twentytwenty": {
-    "path": "twentytwenty/2.6",
-    "rev": "223029",
-    "sha256": "063jcwb3c4qnwp6m0dw0wfvimxnj25xvfssvibhbjlby4ibdxa6k",
-    "version": "2.6"
+    "path": "twentytwenty/2.7",
+    "rev": "235021",
+    "sha256": "0y9r1jhlbr4bxhv0a73kgkg6klgg05l6iy3shhkp130s3hlkhfg1",
+    "version": "2.7"
   },
   "twentytwentyone": {
-    "path": "twentytwentyone/2.2",
-    "rev": "223030",
-    "sha256": "15z84ccabjxy88qpyrjb41f13xvgx27gyg0ivvfh468052jkwna9",
-    "version": "2.2"
+    "path": "twentytwentyone/2.3",
+    "rev": "235022",
+    "sha256": "0nxrlim9mcdn7db5v93shlq1yxani909gwccvsly2wjv777dbakx",
+    "version": "2.3"
   },
   "twentytwentythree": {
-    "path": "twentytwentythree/1.4",
-    "rev": "223032",
-    "sha256": "12n50rffvrzl7vmcz3cbgh1i464hsp6yb9dr8p9000nf877pkq7b",
-    "version": "1.4"
+    "path": "twentytwentythree/1.5",
+    "rev": "235024",
+    "sha256": "09xaxqrrzgmmjlbbpm9jfhajfc90am4qp2dihcx4bbkczb5ahgc3",
+    "version": "1.5"
   },
   "twentytwentytwo": {
-    "path": "twentytwentytwo/1.7",
-    "rev": "223031",
-    "sha256": "1irivpi4asd6gzqjc1fw4fmff7kf8fh2n118pjfr3v8mw5hmfssp",
-    "version": "1.7"
+    "path": "twentytwentytwo/1.8",
+    "rev": "235023",
+    "sha256": "0m35rl6gxjl4idsfaqhjqzgmhspn55iy7zxa8qn5mbl0ls6b5m8q",
+    "version": "1.8"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index 83d3b6d1edae..3ffa1b4f0dd9 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -32,6 +32,7 @@
 , "wp-change-email-sender": "gpl2Plus"
 , "wp-fastest-cache": "gpl2Plus"
 , "wp-gdpr-compliance": "gpl2Plus"
+, "wp-import-export-lite": "gpl3Plus"
 , "wp-mail-smtp": "gpl3Plus"
 , "wp-statistics": "gpl3Only"
 , "wp-swiper": "gpl2Plus"
