From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.*: update
Date: Tue, 17 Jun 2025 16:05:10 +0000
Message-ID: <417593.patch.cb4f2749778d@nixpkgs.nixlore.dev>
In-Reply-To: <417593@nixpkgs.nixlore.dev>
References: <417593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417593/commits/cb4f2749778df37f8e8ee135caf1da75f4cc5483
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oclock: 1.0.5 -> 1.0.6
smproxy: 1.0.7 -> 1.0.8
transset: 1.0.3 -> 1.0.4
twm: 1.0.12 -> 1.0.13.1
viewres: 1.0.7 -> 1.0.8
xbacklight: 1.2.3 -> 1.2.4
xcompmgr: 1.1.9 -> 1.1.10
xcursorgen: 1.0.8 -> 1.0.9
xdm: 1.1.16 -> 1.1.17
xhost: 1.0.9 -> 1.0.10
xinit: 1.4.2 -> 1.4.4
xkbevd: 1.1.5 -> 1.1.6
xprop: 1.2.7 -> 1.2.8
xrandr: 1.5.2 -> 1.5.3
xkeyboard-config: 2.44 -> 2.45
xf86-input-keyboard: 2.0.0 -> 2.1.0
xf86-input-synaptics: 1.9.2 -> 1.10.0
xf86-video-ast: 1.1.6 -> 1.2.0
xf86-video-fbdev: 0.5.0 -> 0.5.1
xf86-video-geode: 2.11.21 -> 2.18.1
libSM: 1.2.5 -> 1.2.6
xorg-server: 21.1.16 -> 21.1.17
---
 pkgs/servers/x11/xorg/default.nix   | 128 ++++++++++++++--------------
 pkgs/servers/x11/xorg/overrides.nix |   5 +-
 pkgs/servers/x11/xorg/tarballs.list |  42 ++++-----
 3 files changed, 89 insertions(+), 86 deletions(-)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 787bf7717c8e..167e0cd2483c 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1842,16 +1842,15 @@ self: with self; {
       libICE,
       libuuid,
       xorgproto,
-      xtrans,
       testers,
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "libSM";
-      version = "1.2.5";
+      version = "1.2.6";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/lib/libSM-1.2.5.tar.xz";
-        sha256 = "1g10pn1zhcyc1ys8skp6p46gn6qgkif8kqdwlz1hsrzgllny3y9a";
+        url = "mirror://xorg/individual/lib/libSM-1.2.6.tar.xz";
+        sha256 = "1gimv11iwzd9gqg345dd8x09szw75v4c2wr5qsdd5gswn6yhlz5y";
       };
       hardeningDisable = [
         "bindnow"
@@ -1863,7 +1862,6 @@ self: with self; {
         libICE
         libuuid
         xorgproto
-        xtrans
       ];
       passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       meta = {
@@ -3407,11 +3405,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "oclock";
-      version = "1.0.5";
+      version = "1.0.6";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/oclock-1.0.5.tar.xz";
-        sha256 = "0p4nqfrhy1srqqzbamp7afa54clbydbhprd1nxbd12g8anb9f2cg";
+        url = "mirror://xorg/individual/app/oclock-1.0.6.tar.xz";
+        sha256 = "1gi41nmf5glvzasri0glka19h6gkpbiy0bwbvdxwl7i15mg5xs1y";
       };
       hardeningDisable = [
         "bindnow"
@@ -3489,11 +3487,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "smproxy";
-      version = "1.0.7";
+      version = "1.0.8";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/smproxy-1.0.7.tar.xz";
-        sha256 = "01gkz4n2pfxiklzzx3ghnm9shx3626jcriwvrs3pvawxrhvr5aaa";
+        url = "mirror://xorg/individual/app/smproxy-1.0.8.tar.xz";
+        sha256 = "1j7n5wxbrbzvrrlmg4r7iak1n9r09543nbfpg38y477cwbm89rgy";
       };
       hardeningDisable = [
         "bindnow"
@@ -3527,11 +3525,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "transset";
-      version = "1.0.3";
+      version = "1.0.4";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/transset-1.0.3.tar.xz";
-        sha256 = "1zp6ldxb3h2zsr4nmkb8aj8ia8v3qvjj3w85by5xh3fxvlq8zqqz";
+        url = "mirror://xorg/individual/app/transset-1.0.4.tar.xz";
+        sha256 = "0f0bgi1jq9zzq2gqaszhgvz2d1clja17z8xnijm36xqkmxsapac1";
       };
       hardeningDisable = [
         "bindnow"
@@ -3569,11 +3567,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "twm";
-      version = "1.0.12";
+      version = "1.0.13.1";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/twm-1.0.12.tar.xz";
-        sha256 = "1r5gfv1gvcjn39v7n6znpnvifwhlw2zf8gfrxq8vph84vva03wma";
+        url = "mirror://xorg/individual/app/twm-1.0.13.1.tar.xz";
+        sha256 = "1igj7lr8xw5ap5wld5a18vav8jn8pa4ajbz5hk495d58b9sk89d5";
       };
       hardeningDisable = [
         "bindnow"
@@ -3607,17 +3605,18 @@ self: with self; {
       fetchurl,
       libXaw,
       libXmu,
+      xorgproto,
       libXt,
       wrapWithXFileSearchPathHook,
       testers,
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "viewres";
-      version = "1.0.7";
+      version = "1.0.8";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/viewres-1.0.7.tar.xz";
-        sha256 = "0a66mz27gcsxd1qq1ij0w8dv4wjvszgbf5ygw5dga40sbc464nmi";
+        url = "mirror://xorg/individual/app/viewres-1.0.8.tar.xz";
+        sha256 = "1lkc5gx7g8zjgjixinq50vlvnv03z2mvj4incdkb341k20miq8jb";
       };
       hardeningDisable = [
         "bindnow"
@@ -3631,6 +3630,7 @@ self: with self; {
       buildInputs = [
         libXaw
         libXmu
+        xorgproto
         libXt
       ];
       passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
@@ -3739,11 +3739,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xbacklight";
-      version = "1.2.3";
+      version = "1.2.4";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xbacklight-1.2.3.tar.bz2";
-        sha256 = "1plssg0s3pbslg6rfzxp9sx8ryvn8l32zyvc8zp9zsbsfwjg69rs";
+        url = "mirror://xorg/individual/app/xbacklight-1.2.4.tar.xz";
+        sha256 = "1vp890ic26y4k2l0haw94z4nim3j7gp3g9w5flw2zj0qdw70phyl";
       };
       hardeningDisable = [
         "bindnow"
@@ -4219,11 +4219,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xcompmgr";
-      version = "1.1.9";
+      version = "1.1.10";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xcompmgr-1.1.9.tar.xz";
-        sha256 = "1w564walyqi3bqnnl8l2d949v64smipdw2q8lnrixl3jhrlvcxa8";
+        url = "mirror://xorg/individual/app/xcompmgr-1.1.10.tar.xz";
+        sha256 = "13xrn0ii8widz0pw31fbdy7x8paf729yqhkmxbm3497jqh4zf93q";
       };
       hardeningDisable = [
         "bindnow"
@@ -4307,11 +4307,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xcursorgen";
-      version = "1.0.8";
+      version = "1.0.9";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xcursorgen-1.0.8.tar.xz";
-        sha256 = "16yc82k4vp7icmf9247z4v38r65pdf032mrpzxj5wa2fggi3rcrj";
+        url = "mirror://xorg/individual/app/xcursorgen-1.0.9.tar.xz";
+        sha256 = "1g1v96yprk5nnkip2w3r2cfsbzzsw0ssy417j3m1djl4mibf3j8c";
       };
       hardeningDisable = [
         "bindnow"
@@ -4388,11 +4388,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xdm";
-      version = "1.1.16";
+      version = "1.1.17";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xdm-1.1.16.tar.xz";
-        sha256 = "1737hz8g3wpgdfj6y11q1xwma40wvgz85ckp6wv0hmz9h6c21wmw";
+        url = "mirror://xorg/individual/app/xdm-1.1.17.tar.xz";
+        sha256 = "0spbxjxxrnfxf8gqncd7bry3z7dvr74ba987cx9iq0qsj7qax54l";
       };
       hardeningDisable = [
         "bindnow"
@@ -4697,11 +4697,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xf86-input-keyboard";
-      version = "2.0.0";
+      version = "2.1.0";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/driver/xf86-input-keyboard-2.0.0.tar.xz";
-        sha256 = "1fgya6a0pzsb8ynp2qhx3bqg6nfc4y2sw9wmk7zd8pqplbqzsrij";
+        url = "mirror://xorg/individual/driver/xf86-input-keyboard-2.1.0.tar.xz";
+        sha256 = "0mvwxrnkq0lzhjr894p420zxffdn34nc2scinmp7qd1hikr51kkp";
       };
       hardeningDisable = [
         "bindnow"
@@ -4811,11 +4811,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xf86-input-synaptics";
-      version = "1.9.2";
+      version = "1.10.0";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/driver/xf86-input-synaptics-1.9.2.tar.xz";
-        sha256 = "0f1cjs9haxhjybfh2lh579s15i2q0q19whynpda3giizj6mlmymq";
+        url = "mirror://xorg/individual/driver/xf86-input-synaptics-1.10.0.tar.xz";
+        sha256 = "1hmm3g6ab4bs4hm6kmv508fdc8kr2blzb1vsz1lhipcf0vdnmhp0";
       };
       hardeningDisable = [
         "bindnow"
@@ -5046,11 +5046,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xf86-video-ast";
-      version = "1.1.6";
+      version = "1.2.0";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/driver/xf86-video-ast-1.1.6.tar.xz";
-        sha256 = "1bqdjcxi8fj48821322djdqnrla2i48wqckdf364zagrqyllyxbm";
+        url = "mirror://xorg/individual/driver/xf86-video-ast-1.2.0.tar.xz";
+        sha256 = "14sx6dm0nmbf1fs8cazmak0aqjpjpv9wv7v09w86ff04m7f4gal6";
       };
       hardeningDisable = [
         "bindnow"
@@ -5242,11 +5242,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xf86-video-fbdev";
-      version = "0.5.0";
+      version = "0.5.1";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/driver/xf86-video-fbdev-0.5.0.tar.bz2";
-        sha256 = "16a66zr0l1lmssa07i3rzy07djxnb45c17ks8c71h8l06xgxihyw";
+        url = "mirror://xorg/individual/driver/xf86-video-fbdev-0.5.1.tar.xz";
+        sha256 = "11zk8whari4m99ad3w30xwcjkgya4xbcpmg8710q14phkbxw0aww";
       };
       hardeningDisable = [
         "bindnow"
@@ -5280,11 +5280,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xf86-video-geode";
-      version = "2.11.21";
+      version = "2.18.1";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/driver/xf86-video-geode-2.11.21.tar.xz";
-        sha256 = "07lzbyxss0m5i4j58z43zri2baawci9q1ykv1g828wqi2hzsqml2";
+        url = "mirror://xorg/individual/driver/xf86-video-geode-2.18.1.tar.xz";
+        sha256 = "0a8c6g3ndzf76rrrm3dwzmndcdy4y2qfai4324sdkmi8k9szicjr";
       };
       hardeningDisable = [
         "bindnow"
@@ -6884,11 +6884,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xhost";
-      version = "1.0.9";
+      version = "1.0.10";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xhost-1.0.9.tar.xz";
-        sha256 = "0ib66h78ykc4zki4arh8hkcsgk1mk8yyy0ay5sdb2d908qqvb1pa";
+        url = "mirror://xorg/individual/app/xhost-1.0.10.tar.xz";
+        sha256 = "1qavfaxqpj2mp2jdb8ivvv7bza546lff95dq90lp3727b40dgbx8";
       };
       hardeningDisable = [
         "bindnow"
@@ -6925,11 +6925,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xinit";
-      version = "1.4.2";
+      version = "1.4.4";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xinit-1.4.2.tar.xz";
-        sha256 = "08qz6f6yhis6jdcp6hzspql6ib9a9zp0ddhhbac1b7zg4a6xrn5p";
+        url = "mirror://xorg/individual/app/xinit-1.4.4.tar.xz";
+        sha256 = "1ygymifhg500sx1ybk8x4d1zn4g4ywvlnyvqwcf9hzsc2rx7r920";
       };
       hardeningDisable = [
         "bindnow"
@@ -7043,11 +7043,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xkbevd";
-      version = "1.1.5";
+      version = "1.1.6";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xkbevd-1.1.5.tar.xz";
-        sha256 = "0swjhk33fp15060hhzycmk288ys51wwm6l7p9xy4blz95mq7nd9q";
+        url = "mirror://xorg/individual/app/xkbevd-1.1.6.tar.xz";
+        sha256 = "0gh73dsf4ic683k9zn2nj9bpff6dmv3gzcb3zx186mpq9kw03d6r";
       };
       hardeningDisable = [
         "bindnow"
@@ -7521,8 +7521,8 @@ self: with self; {
       version = "21.1.17";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/xserver/xorg-server-21.1.16.tar.xz";
-        sha256 = "b14a116d2d805debc5b5b2aac505a279e69b217dae2fae2dfcb62400471a9970";
+        url = "mirror://xorg/individual/xserver/xorg-server-21.1.17.tar.xz";
+        sha256 = "1l7cxxk2z8vxz42a3bjm7l2mzhd44kna9lwk5lncvx2m3b143552";
       };
       hardeningDisable = [
         "bindnow"
@@ -7603,11 +7603,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xprop";
-      version = "1.2.7";
+      version = "1.2.8";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xprop-1.2.7.tar.xz";
-        sha256 = "0pw2iv7dcy2xq5fh3427nx88pjj9d9rry3930qj1c6mricaf6dj4";
+        url = "mirror://xorg/individual/app/xprop-1.2.8.tar.xz";
+        sha256 = "1vk7kl10ykgqp2iw4m1q4j1zrbkxibd1rdb9cjgl6yzgnyny52fn";
       };
       hardeningDisable = [
         "bindnow"
@@ -7641,11 +7641,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xrandr";
-      version = "1.5.2";
+      version = "1.5.3";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/app/xrandr-1.5.2.tar.xz";
-        sha256 = "0h7jy4c5zgrr06fimnnxhy5ba782b1n4aik29g6bln4h1mwy9gn8";
+        url = "mirror://xorg/individual/app/xrandr-1.5.3.tar.xz";
+        sha256 = "0744kfafd98q2zswyzva837qgvmdpfv80ilnp7x4fhdpmmk7bpgq";
       };
       hardeningDisable = [
         "bindnow"
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 9554c2342c43..e324f91246d2 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -480,7 +480,10 @@ self: super:
       "dev"
       "doc"
     ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.libICE ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
+      xorg.libICE
+      xorg.xtrans
+    ];
   });
 
   libXrender = super.libXrender.overrideAttrs (attrs: {
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index afbf7c57568b..3a8c36eccda4 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -12,22 +12,22 @@ mirror://xorg/individual/app/iceauth-1.0.10.tar.xz
 mirror://xorg/individual/app/ico-1.0.6.tar.xz
 mirror://xorg/individual/app/listres-1.0.6.tar.xz
 mirror://xorg/individual/app/mkfontscale-1.2.3.tar.xz
-mirror://xorg/individual/app/oclock-1.0.5.tar.xz
+mirror://xorg/individual/app/oclock-1.0.6.tar.xz
 mirror://xorg/individual/app/setxkbmap-1.3.4.tar.xz
-mirror://xorg/individual/app/smproxy-1.0.7.tar.xz
-mirror://xorg/individual/app/transset-1.0.3.tar.xz
-mirror://xorg/individual/app/twm-1.0.12.tar.xz
-mirror://xorg/individual/app/viewres-1.0.7.tar.xz
+mirror://xorg/individual/app/smproxy-1.0.8.tar.xz
+mirror://xorg/individual/app/transset-1.0.4.tar.xz
+mirror://xorg/individual/app/twm-1.0.13.1.tar.xz
+mirror://xorg/individual/app/viewres-1.0.8.tar.xz
 mirror://xorg/individual/app/x11perf-1.6.1.tar.bz2
 mirror://xorg/individual/app/xauth-1.1.4.tar.xz
-mirror://xorg/individual/app/xbacklight-1.2.3.tar.bz2
+mirror://xorg/individual/app/xbacklight-1.2.4.tar.xz
 mirror://xorg/individual/app/xcalc-1.1.2.tar.xz
 mirror://xorg/individual/app/xclock-1.1.1.tar.xz
 mirror://xorg/individual/app/xcmsdb-1.0.7.tar.xz
-mirror://xorg/individual/app/xcompmgr-1.1.9.tar.xz
+mirror://xorg/individual/app/xcompmgr-1.1.10.tar.xz
 mirror://xorg/individual/app/xconsole-1.1.0.tar.xz
-mirror://xorg/individual/app/xcursorgen-1.0.8.tar.xz
-mirror://xorg/individual/app/xdm-1.1.16.tar.xz
+mirror://xorg/individual/app/xcursorgen-1.0.9.tar.xz
+mirror://xorg/individual/app/xdm-1.1.17.tar.xz
 mirror://xorg/individual/app/xdpyinfo-1.3.4.tar.xz
 mirror://xorg/individual/app/xdriinfo-1.0.7.tar.xz
 mirror://xorg/individual/app/xev-1.2.6.tar.xz
@@ -38,11 +38,11 @@ mirror://xorg/individual/app/xfs-1.2.2.tar.xz
 mirror://xorg/individual/app/xfsinfo-1.0.7.tar.xz
 mirror://xorg/individual/app/xgamma-1.0.7.tar.xz
 mirror://xorg/individual/app/xgc-1.0.6.tar.xz
-mirror://xorg/individual/app/xhost-1.0.9.tar.xz
-mirror://xorg/individual/app/xinit-1.4.2.tar.xz
+mirror://xorg/individual/app/xhost-1.0.10.tar.xz
+mirror://xorg/individual/app/xinit-1.4.4.tar.xz
 mirror://xorg/individual/app/xinput-1.6.4.tar.xz
 mirror://xorg/individual/app/xkbcomp-1.4.7.tar.xz
-mirror://xorg/individual/app/xkbevd-1.1.5.tar.xz
+mirror://xorg/individual/app/xkbevd-1.1.6.tar.xz
 mirror://xorg/individual/app/xkbprint-1.0.7.tar.xz
 mirror://xorg/individual/app/xkbutils-1.0.6.tar.xz
 mirror://xorg/individual/app/xkill-1.0.6.tar.xz
@@ -55,8 +55,8 @@ mirror://xorg/individual/app/xmessage-1.0.7.tar.xz
 mirror://xorg/individual/app/xmodmap-1.0.11.tar.xz
 mirror://xorg/individual/app/xmore-1.0.4.tar.xz
 mirror://xorg/individual/app/xpr-1.2.0.tar.xz
-mirror://xorg/individual/app/xprop-1.2.7.tar.xz
-mirror://xorg/individual/app/xrandr-1.5.2.tar.xz
+mirror://xorg/individual/app/xprop-1.2.8.tar.xz
+mirror://xorg/individual/app/xrandr-1.5.3.tar.xz
 mirror://xorg/individual/app/xrdb-1.2.2.tar.xz
 mirror://xorg/individual/app/xrefresh-1.1.0.tar.xz
 mirror://xorg/individual/app/xset-1.2.5.tar.xz
@@ -71,22 +71,22 @@ mirror://xorg/individual/app/xwud-1.0.7.tar.xz
 mirror://xorg/individual/data/xcursor-themes-1.0.7.tar.xz
 mirror://xorg/individual/driver/xf86-input-evdev-2.11.0.tar.xz
 mirror://xorg/individual/driver/xf86-input-joystick-1.6.4.tar.xz
-mirror://xorg/individual/driver/xf86-input-keyboard-2.0.0.tar.xz
+mirror://xorg/individual/driver/xf86-input-keyboard-2.1.0.tar.xz
 mirror://xorg/individual/driver/xf86-input-libinput-1.5.0.tar.xz
 mirror://xorg/individual/driver/xf86-input-mouse-1.9.5.tar.xz
-mirror://xorg/individual/driver/xf86-input-synaptics-1.9.2.tar.xz
+mirror://xorg/individual/driver/xf86-input-synaptics-1.10.0.tar.xz
 mirror://xorg/individual/driver/xf86-input-vmmouse-13.2.0.tar.xz
 mirror://xorg/individual/driver/xf86-input-void-1.4.2.tar.xz
 mirror://xorg/individual/driver/xf86-video-amdgpu-23.0.0.tar.xz
 mirror://xorg/individual/driver/xf86-video-apm-1.3.0.tar.bz2
 mirror://xorg/individual/driver/xf86-video-ark-0.7.6.tar.xz
-mirror://xorg/individual/driver/xf86-video-ast-1.1.6.tar.xz
+mirror://xorg/individual/driver/xf86-video-ast-1.2.0.tar.xz
 mirror://xorg/individual/driver/xf86-video-ati-22.0.0.tar.xz
 mirror://xorg/individual/driver/xf86-video-chips-1.5.0.tar.xz
 mirror://xorg/individual/driver/xf86-video-cirrus-1.6.0.tar.xz
 mirror://xorg/individual/driver/xf86-video-dummy-0.4.1.tar.xz
-mirror://xorg/individual/driver/xf86-video-fbdev-0.5.0.tar.bz2
-mirror://xorg/individual/driver/xf86-video-geode-2.11.21.tar.xz
+mirror://xorg/individual/driver/xf86-video-fbdev-0.5.1.tar.xz
+mirror://xorg/individual/driver/xf86-video-geode-2.18.1.tar.xz
 mirror://xorg/individual/driver/xf86-video-glide-1.2.2.tar.bz2
 mirror://xorg/individual/driver/xf86-video-glint-1.2.9.tar.bz2
 mirror://xorg/individual/driver/xf86-video-i128-1.4.1.tar.xz
@@ -161,7 +161,7 @@ mirror://xorg/individual/lib/libdmx-1.1.5.tar.xz
 mirror://xorg/individual/lib/libfontenc-1.1.8.tar.xz
 mirror://xorg/individual/lib/libFS-1.0.10.tar.xz
 mirror://xorg/individual/lib/libICE-1.1.2.tar.xz
-mirror://xorg/individual/lib/libSM-1.2.5.tar.xz
+mirror://xorg/individual/lib/libSM-1.2.6.tar.xz
 mirror://xorg/individual/lib/libWindowsWM-1.0.1.tar.bz2
 mirror://xorg/individual/lib/libX11-1.8.12.tar.xz
 mirror://xorg/individual/lib/libXau-1.0.12.tar.xz
@@ -197,4 +197,4 @@ mirror://xorg/individual/lib/libXxf86dga-1.1.6.tar.xz
 mirror://xorg/individual/lib/libXxf86misc-1.0.4.tar.bz2
 mirror://xorg/individual/lib/libXxf86vm-1.1.6.tar.xz
 mirror://xorg/individual/lib/xcb-util-cursor-0.1.5.tar.xz
-mirror://xorg/individual/xserver/xorg-server-21.1.16.tar.xz
+mirror://xorg/individual/xserver/xorg-server-21.1.17.tar.xz
