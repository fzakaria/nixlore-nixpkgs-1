From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] elpa-packages: updated 2024-12-05 (from overlay)
Date: Wed, 04 Dec 2024 23:57:32 +0000
Message-ID: <361913.patch.6f8d49efe9be@nixpkgs.nixlore.dev>
In-Reply-To: <361913@nixpkgs.nixlore.dev>
References: <361913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361913/commits/6f8d49efe9be43a783183f7c93c0ec8d06157d74
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/elpa-generated.nix   | 244 +++++++++++-------
 1 file changed, 151 insertions(+), 93 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index b343604a9b6f..ba7e41e8bf2b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -441,10 +441,10 @@
     elpaBuild {
       pname = "auctex-cont-latexmk";
       ename = "auctex-cont-latexmk";
-      version = "0.2";
+      version = "0.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/auctex-cont-latexmk-0.2.tar";
-        sha256 = "0ggyjxjqwpx3h1963i8w96m6kisc65ni9hksn2kjfjddnj1hx0hf";
+        url = "https://elpa.gnu.org/packages/auctex-cont-latexmk-0.3.tar";
+        sha256 = "1s1fp8cajwcsvrnvbhnlzfsphpflsv6fzmc624578sz2m0p1wg6n";
       };
       packageRequires = [ auctex ];
       meta = {
@@ -655,10 +655,10 @@
     elpaBuild {
       pname = "beframe";
       ename = "beframe";
-      version = "1.1.1";
+      version = "1.2.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/beframe-1.1.1.tar";
-        sha256 = "0xx2zvgjilivi6nnr2x9bwwcifinj66j6r07wxjawqkrsknyypas";
+        url = "https://elpa.gnu.org/packages/beframe-1.2.1.tar";
+        sha256 = "0a92n45dy5f0d69a2dxzqfy7wvi9d7mrfjqy2z52gr2f8nkl7qgf";
       };
       packageRequires = [ ];
       meta = {
@@ -733,20 +733,26 @@
   ) { };
   bluetooth = callPackage (
     {
+      compat,
       dash,
       elpaBuild,
       fetchurl,
       lib,
+      transient,
     }:
     elpaBuild {
       pname = "bluetooth";
       ename = "bluetooth";
-      version = "0.3.1";
+      version = "0.4.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/bluetooth-0.3.1.tar";
-        sha256 = "1yjqjm6cis6bq18li63hbhc4qzki3486xvdjkzs2gj4chc1yw1x4";
+        url = "https://elpa.gnu.org/packages/bluetooth-0.4.1.tar";
+        sha256 = "1chi9xjg5zcg6qycn2n442adhhmip1vpvg12szf1raq3zhg7lr01";
       };
-      packageRequires = [ dash ];
+      packageRequires = [
+        compat
+        dash
+        transient
+      ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/bluetooth.html";
         license = lib.licenses.free;
@@ -1198,6 +1204,7 @@
   ) { };
   code-cells = callPackage (
     {
+      compat,
       elpaBuild,
       fetchurl,
       lib,
@@ -1205,12 +1212,12 @@
     elpaBuild {
       pname = "code-cells";
       ename = "code-cells";
-      version = "0.4";
+      version = "0.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/code-cells-0.4.tar";
-        sha256 = "0kxpnydxlj8pqh54c4c80jlyc6jcplf89bkh3jmm509fmyr7sf20";
+        url = "https://elpa.gnu.org/packages/code-cells-0.5.tar";
+        sha256 = "04fvn0lwvnvf907k13822jpxyyi6cf55v543i9iqy57dav6sn2jx";
       };
-      packageRequires = [ ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/code-cells.html";
         license = lib.licenses.free;
@@ -1241,19 +1248,24 @@
   ) { };
   comint-mime = callPackage (
     {
+      compat,
       elpaBuild,
       fetchurl,
       lib,
+      mathjax,
     }:
     elpaBuild {
       pname = "comint-mime";
       ename = "comint-mime";
-      version = "0.6";
+      version = "0.7";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/comint-mime-0.6.tar";
-        sha256 = "017d62n3n2jmsxb3r9jm4vk8vpapddbxfjjh8ww1vgcbzqr76zwy";
+        url = "https://elpa.gnu.org/packages/comint-mime-0.7.tar";
+        sha256 = "1scf7b72kzqcf51svww3rbamdnm607pvzg04rdcglc2cna1n2apa";
       };
-      packageRequires = [ ];
+      packageRequires = [
+        compat
+        mathjax
+      ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/comint-mime.html";
         license = lib.licenses.free;
@@ -1452,10 +1464,10 @@
     elpaBuild {
       pname = "consult-denote";
       ename = "consult-denote";
-      version = "0.2.1";
+      version = "0.2.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/consult-denote-0.2.1.tar";
-        sha256 = "15hih62a6lyfgw3ha86hppc9wp468gslrdcnx8kcz0dlkvp0k1kx";
+        url = "https://elpa.gnu.org/packages/consult-denote-0.2.2.tar";
+        sha256 = "1dpl9aq25j9nbrxa469gl584km93ry2rnkm0ydxljid9w15szpls";
       };
       packageRequires = [
         consult
@@ -1472,21 +1484,17 @@
       consult,
       elpaBuild,
       fetchurl,
-      haskell-mode,
       lib,
     }:
     elpaBuild {
       pname = "consult-hoogle";
       ename = "consult-hoogle";
-      version = "0.2.2";
+      version = "0.3.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/consult-hoogle-0.2.2.tar";
-        sha256 = "07z98nnxcaaws18by4id6c45yxlfwb9fk3p0gzll4ngym29zkd8c";
+        url = "https://elpa.gnu.org/packages/consult-hoogle-0.3.0.tar";
+        sha256 = "0jpyncx1zc8kzmnr0wlq81qz0y3jgk421yw0picjj8yflj6905ix";
       };
-      packageRequires = [
-        consult
-        haskell-mode
-      ];
+      packageRequires = [ consult ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/consult-hoogle.html";
         license = lib.licenses.free;
@@ -1806,10 +1814,10 @@
     elpaBuild {
       pname = "dape";
       ename = "dape";
-      version = "0.16.0";
+      version = "0.17.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/dape-0.16.0.tar";
-        sha256 = "0zv2l2d91ywbi2v36kn7na94lm09zz5yyq50xdf5i44h9ridz7zw";
+        url = "https://elpa.gnu.org/packages/dape-0.17.0.tar";
+        sha256 = "113lmy0q1yk81cfi9dbig8p9bmhyqy6w1bvhn91m79my05ny2rxd";
       };
       packageRequires = [ jsonrpc ];
       meta = {
@@ -1893,10 +1901,10 @@
     elpaBuild {
       pname = "debbugs";
       ename = "debbugs";
-      version = "0.41";
+      version = "0.42";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/debbugs-0.41.tar";
-        sha256 = "0nchb7dnkrn34nh3bi0k5xmsn3da9m9v4iksh18045mfj6wn6bl5";
+        url = "https://elpa.gnu.org/packages/debbugs-0.42.tar";
+        sha256 = "0n0kvkyzggn8q72dpy6c7rsjwn1rjx0r33y5jc080j7sw85xpigg";
       };
       packageRequires = [ soap-client ];
       meta = {
@@ -2531,10 +2539,10 @@
     elpaBuild {
       pname = "eev";
       ename = "eev";
-      version = "20241002";
+      version = "20241123";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/eev-20241002.tar";
-        sha256 = "0cl65zxryr6mlhbbpb9nbmabn8vnwc17vpqr7611s79jb9a7xsvf";
+        url = "https://elpa.gnu.org/packages/eev-20241123.tar";
+        sha256 = "1bb2134jggj4xg49cwy8ivfb12yafxyy2p5k4rca9an3cr4s8ci7";
       };
       packageRequires = [ ];
       meta = {
@@ -2552,10 +2560,10 @@
     elpaBuild {
       pname = "ef-themes";
       ename = "ef-themes";
-      version = "1.8.0";
+      version = "1.9.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ef-themes-1.8.0.tar";
-        sha256 = "0fv7m4cd4sdn8skx5li8g41kyjniwzfp8sn7jd9s4f7wzls5rnay";
+        url = "https://elpa.gnu.org/packages/ef-themes-1.9.0.tar";
+        sha256 = "03gi3gwrng9arffypmlnd96404yxac78k59q5yb1y1f8fahy199k";
       };
       packageRequires = [ ];
       meta = {
@@ -2681,10 +2689,10 @@
     elpaBuild {
       pname = "elisa";
       ename = "elisa";
-      version = "1.0.4";
+      version = "1.1.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/elisa-1.0.4.tar";
-        sha256 = "07f9micfp3p8r58kdnqv0pa7i8nyqaz35llahwp2jl16c63pl9wn";
+        url = "https://elpa.gnu.org/packages/elisa-1.1.3.tar";
+        sha256 = "0370gvj3r701i2acp3wq705a9n534g719nzz8bg9a4lry76f2crv";
       };
       packageRequires = [
         async
@@ -2727,19 +2735,21 @@
       lib,
       llm,
       spinner,
+      transient,
     }:
     elpaBuild {
       pname = "ellama";
       ename = "ellama";
-      version = "0.11.14";
+      version = "0.13.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ellama-0.11.14.tar";
-        sha256 = "1xd1pj02kgz83wsvygi5p7hlzx2898d38jmwq899qzpjn80jajb1";
+        url = "https://elpa.gnu.org/packages/ellama-0.13.0.tar";
+        sha256 = "0wfn8fv124qxf9yxl4lsa3hwlicmaiv2zzn8w4vhmlni1kf37nlw";
       };
       packageRequires = [
         compat
         llm
         spinner
+        transient
       ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ellama.html";
@@ -2866,10 +2876,10 @@
     elpaBuild {
       pname = "emms";
       ename = "emms";
-      version = "20.1";
+      version = "20.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/emms-20.1.tar";
-        sha256 = "0h0v31f1q7k45k8s9kncvim3a7np7fgjz4qg9v8gjc5ag01dzwkx";
+        url = "https://elpa.gnu.org/packages/emms-20.2.tar";
+        sha256 = "0amc956amyfsjlq5aqc7nk2cs2ph2zcpci5wkms6w973wx67z2j6";
       };
       packageRequires = [
         cl-lib
@@ -3836,10 +3846,10 @@
     elpaBuild {
       pname = "gtags-mode";
       ename = "gtags-mode";
-      version = "1.8.1";
+      version = "1.8.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/gtags-mode-1.8.1.tar";
-        sha256 = "1n4mc33hz12p0fljrs4big317148272vz2zn16n98sakpv7jk4b6";
+        url = "https://elpa.gnu.org/packages/gtags-mode-1.8.2.tar";
+        sha256 = "1lmaaqlklsifjzagi3miplr17vmzqjzglbkxccffj50mi6y5w4cs";
       };
       packageRequires = [ ];
       meta = {
@@ -4099,10 +4109,10 @@
     elpaBuild {
       pname = "indent-bars";
       ename = "indent-bars";
-      version = "0.8";
+      version = "0.8.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/indent-bars-0.8.tar";
-        sha256 = "0sy34xkghlwndyrismdrrsgnsz2901j8pdpfy8drbka6x4g6x36k";
+        url = "https://elpa.gnu.org/packages/indent-bars-0.8.2.tar";
+        sha256 = "1bhdrykkklsscgiz3p29x8kdkw0kbc4mlpnhxghvphx159clhgym";
       };
       packageRequires = [ compat ];
       meta = {
@@ -4605,10 +4615,10 @@
     elpaBuild {
       pname = "kubed";
       ename = "kubed";
-      version = "0.4.1";
+      version = "0.4.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/kubed-0.4.1.tar";
-        sha256 = "1p0r6jcwydh25ff613imr49yjw4hhy9wcxlzxrk3d2szipj4q8hs";
+        url = "https://elpa.gnu.org/packages/kubed-0.4.2.tar";
+        sha256 = "0qbc8cw8a823dhqa34xhbf3mdbdihzdg1v0ya7ykm3789c2dhddb";
       };
       packageRequires = [ ];
       meta = {
@@ -4857,16 +4867,22 @@
       fetchurl,
       lib,
       plz,
+      plz-event-source,
+      plz-media-type,
     }:
     elpaBuild {
       pname = "llm";
       ename = "llm";
-      version = "0.17.4";
+      version = "0.19.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/llm-0.17.4.tar";
-        sha256 = "01a4vnbffrh53q1j2if63a05j4859rzrrf7p3fisfbfj1cr2ywvw";
+        url = "https://elpa.gnu.org/packages/llm-0.19.1.tar";
+        sha256 = "03f8yvnq1n2pns62iji2iz50f30wxw50n9a6cxgd9p2vkd4pjb0g";
       };
-      packageRequires = [ plz ];
+      packageRequires = [
+        plz
+        plz-event-source
+        plz-media-type
+      ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/llm.html";
         license = lib.licenses.free;
@@ -5148,6 +5164,27 @@
       };
     }
   ) { };
+  mathjax = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "mathjax";
+      ename = "mathjax";
+      version = "0.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/mathjax-0.1.tar";
+        sha256 = "16023kbzkc2v455bx7l4pfy3j7z1iba7rpv0ykzk2rz21i4jan7w";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/mathjax.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   mct = callPackage (
     {
       elpaBuild,
@@ -5349,10 +5386,10 @@
     elpaBuild {
       pname = "modus-themes";
       ename = "modus-themes";
-      version = "4.5.0";
+      version = "4.6.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/modus-themes-4.5.0.tar";
-        sha256 = "1f75rkl6bvqsc2s4fz67rk3h3fl9qw4vay0dj1agas4x0zskm89v";
+        url = "https://elpa.gnu.org/packages/modus-themes-4.6.0.tar";
+        sha256 = "19hg2gqpa19rnlj0pn7v8sd52q5mkinf39l7rb0a6xqbkfzqvsnd";
       };
       packageRequires = [ ];
       meta = {
@@ -5777,10 +5814,10 @@
     elpaBuild {
       pname = "ob-asymptote";
       ename = "ob-asymptote";
-      version = "1.0";
+      version = "1.0.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ob-asymptote-1.0.tar";
-        sha256 = "1hmqbkrqg18w454xg37rg5cg0q3vd0b0fm14n5chihqrwwnwrf4l";
+        url = "https://elpa.gnu.org/packages/ob-asymptote-1.0.1.tar";
+        sha256 = "0f1vpq691pna1p1lgqw2nzmdw25sjsmpcvgm2lj7n14kg7dizxal";
       };
       packageRequires = [ ];
       meta = {
@@ -5927,10 +5964,10 @@
     elpaBuild {
       pname = "org";
       ename = "org";
-      version = "9.7.12";
+      version = "9.7.16";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/org-9.7.12.tar";
-        sha256 = "0v0mims57k5ffaf9i8szmrq3zvk3zd7xz7386k8lwc58mmhhdw15";
+        url = "https://elpa.gnu.org/packages/org-9.7.16.tar";
+        sha256 = "1d6vxd7ssfb1v00a37dr723v9cg8i8v78lcymqndqhy6f2ji1f06";
       };
       packageRequires = [ ];
       meta = {
@@ -6516,10 +6553,10 @@
     elpaBuild {
       pname = "plz-media-type";
       ename = "plz-media-type";
-      version = "0.2.1";
+      version = "0.2.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/plz-media-type-0.2.1.tar";
-        sha256 = "05hr78iw9s34vf2lpyh79xfnd4gs4q07rha1ahdrmxvkk9mnmk90";
+        url = "https://elpa.gnu.org/packages/plz-media-type-0.2.2.tar";
+        sha256 = "0m1hm2myc5pqax8kkz910wn3443pxdsav7rcf7bcqnim4l0ismvn";
       };
       packageRequires = [ plz ];
       meta = {
@@ -6686,10 +6723,10 @@
     elpaBuild {
       pname = "preview-auto";
       ename = "preview-auto";
-      version = "0.3";
+      version = "0.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/preview-auto-0.3.tar";
-        sha256 = "19jih2bn6ac82jx6w7jhv9hbz47c8argv24lfglvv6532fda218r";
+        url = "https://elpa.gnu.org/packages/preview-auto-0.4.tar";
+        sha256 = "0jsahj6ylrs4hlr57i0ibkj9bhc3jbg84k3pk8g5rg27xiwncczy";
       };
       packageRequires = [ auctex ];
       meta = {
@@ -7010,10 +7047,10 @@
     elpaBuild {
       pname = "rcirc-sqlite";
       ename = "rcirc-sqlite";
-      version = "1.0.3";
+      version = "1.0.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/rcirc-sqlite-1.0.3.tar";
-        sha256 = "11m6n93qwfkn6jhn3vlvdz48wsqixlkbwbxsx3qdyj8jmjqpjvz6";
+        url = "https://elpa.gnu.org/packages/rcirc-sqlite-1.0.4.tar";
+        sha256 = "0bxih4m3rn76lq5q2hbq04fb0yqfy848cqfzl7gii1qsrfplqcal";
       };
       packageRequires = [ ];
       meta = {
@@ -8192,10 +8229,10 @@
     elpaBuild {
       pname = "svg-tag-mode";
       ename = "svg-tag-mode";
-      version = "0.3.2";
+      version = "0.3.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/svg-tag-mode-0.3.2.tar";
-        sha256 = "0wzcq00kbjpbwz7acn4d7jd98v5kicq3iwgf6dnmz2kflvkfwkvr";
+        url = "https://elpa.gnu.org/packages/svg-tag-mode-0.3.3.tar";
+        sha256 = "14vkjy3dvvvkhxi3m8d56m0dpvg9gpbwmmb0dchz8ap8wjbvc85j";
       };
       packageRequires = [ svg-lib ];
       meta = {
@@ -8651,10 +8688,10 @@
     elpaBuild {
       pname = "tramp";
       ename = "tramp";
-      version = "2.7.1.3";
+      version = "2.7.1.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/tramp-2.7.1.3.tar";
-        sha256 = "0ii16y283yidql05f69yx0x2jf71w8niq5k8mlrqq05z5h4h3sw3";
+        url = "https://elpa.gnu.org/packages/tramp-2.7.1.5.tar";
+        sha256 = "11a2zyk0d1y9bxhdqfzcx4ynazfs6hb3mdgpz5kp9p3lk8l6bz5g";
       };
       packageRequires = [ ];
       meta = {
@@ -8737,10 +8774,10 @@
     elpaBuild {
       pname = "transient";
       ename = "transient";
-      version = "0.7.7";
+      version = "0.7.9";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/transient-0.7.7.tar";
-        sha256 = "07c1n76nlchm5pp74hnx7bkwiibpal1ajdkmj559ja3099rgghkx";
+        url = "https://elpa.gnu.org/packages/transient-0.7.9.tar";
+        sha256 = "07d5pzd7nalnjxn6wpj6vpfg8pldnwh69l85immmiww03vl8ngrf";
       };
       packageRequires = [
         compat
@@ -8831,10 +8868,10 @@
     elpaBuild {
       pname = "triples";
       ename = "triples";
-      version = "0.4.0";
+      version = "0.4.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/triples-0.4.0.tar";
-        sha256 = "0g29i33bmh9gh4mmk92h6vhhw42k1f2ph02qlrasn0w5fq3pg8vp";
+        url = "https://elpa.gnu.org/packages/triples-0.4.1.tar";
+        sha256 = "1x5sws7zhm9wz5d430bs8g8rnxn4y57pqkqhxcsi9d3vbs39wfn8";
       };
       packageRequires = [ seq ];
       meta = {
@@ -9870,6 +9907,27 @@
       };
     }
   ) { };
+  yaml = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "yaml";
+      ename = "yaml";
+      version = "1.0.0";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/yaml-1.0.0.tar";
+        sha256 = "0yvfrijjjm17qidyi50nrsvw2m3bqw6p72za7w8v4ywxfl7b59c6";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/yaml.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   yasnippet = callPackage (
     {
       cl-lib ? null,
