From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] td: regen lockfiles to fix build
Date: Mon, 27 Jan 2025 21:50:00 +0000
Message-ID: <377415.patch.11365a8a1608@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/11365a8a1608a6d355d7fb120f3aff012029a2ed
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/td/Gemfile.lock | 34 ++++++++------
 pkgs/tools/misc/td/gemset.nix   | 82 +++++++++++++++++++++++++--------
 2 files changed, 81 insertions(+), 35 deletions(-)

diff --git a/pkgs/tools/misc/td/Gemfile.lock b/pkgs/tools/misc/td/Gemfile.lock
index b777a8b411aa..c2da073eeeb5 100644
--- a/pkgs/tools/misc/td/Gemfile.lock
+++ b/pkgs/tools/misc/td/Gemfile.lock
@@ -1,32 +1,36 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    fluent-logger (0.8.0)
+    fluent-logger (0.9.1)
       msgpack (>= 1.0.0, < 2)
     hirb (0.7.3)
-    httpclient (2.8.3)
-    msgpack (1.2.6)
-    parallel (1.13.0)
-    ruby-progressbar (1.10.0)
-    rubyzip (1.2.2)
-    td (0.16.4)
+    httpclient (2.9.0)
+      mutex_m
+    msgpack (1.8.0)
+    mutex_m (0.3.0)
+    parallel (1.20.1)
+    rexml (3.4.1)
+    ruby-progressbar (1.13.0)
+    rubyzip (1.3.0)
+    td (0.17.1)
       hirb (>= 0.4.5)
       msgpack
-      parallel (~> 1.8)
+      parallel (~> 1.20.0)
+      rexml
       ruby-progressbar (~> 1.7)
-      rubyzip (>= 1.2.1)
-      td-client (>= 1.0.6, < 2)
+      rubyzip (~> 1.3.0)
+      td-client (>= 1.0.8, < 2)
       td-logger (>= 0.3.21, < 2)
-      yajl-ruby (~> 1.1)
+      yajl-ruby (>= 1.3.1, < 2.0)
       zip-zip (~> 0.3)
-    td-client (1.0.6)
+    td-client (1.0.8)
       httpclient (>= 2.7)
       msgpack (>= 0.5.6, < 2)
-    td-logger (0.3.27)
+    td-logger (0.3.28)
       fluent-logger (>= 0.5.0, < 2.0)
       msgpack (>= 0.5.6, < 2.0)
       td-client (>= 0.8.66, < 2.0)
-    yajl-ruby (1.4.1)
+    yajl-ruby (1.4.3)
     zip-zip (0.3)
       rubyzip (>= 1.0.0)
 
@@ -37,4 +41,4 @@ DEPENDENCIES
   td
 
 BUNDLED WITH
-   2.1.4
+   2.6.2
diff --git a/pkgs/tools/misc/td/gemset.nix b/pkgs/tools/misc/td/gemset.nix
index 5a0bb8a3fc63..a969e4e5f90a 100644
--- a/pkgs/tools/misc/td/gemset.nix
+++ b/pkgs/tools/misc/td/gemset.nix
@@ -1,12 +1,14 @@
 {
   fluent-logger = {
     dependencies = [ "msgpack" ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yr6vrai4fqajpzybmdlajf8wzsgy29kr1318amn21y9nhjlnys5";
+      sha256 = "1qlc1gw0jnb86mc43cxhh0iflqwj5dds0v3k75g5my2h7wi4vzib";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.9.1";
   };
   hirb = {
     source = {
@@ -17,50 +19,82 @@
     version = "0.7.3";
   };
   httpclient = {
+    dependencies = [ "mutex_m" ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19mxmvghp7ki3klsxwrlwr431li7hm1lczhhj8z4qihl2acy8l99";
+      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
       type = "gem";
     };
-    version = "2.8.3";
+    version = "2.9.0";
   };
   msgpack = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0031gd2mjyba6jb7m97sqa149zjkr0vzn2s2gpb3m9nb67gqkm13";
+      sha256 = "0cnpnbn2yivj9gxkh8mjklbgnpx6nf7b8j2hky01dl0040hy0k76";
       type = "gem";
     };
-    version = "1.2.6";
+    version = "1.8.0";
+  };
+  mutex_m = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l875dw0lk7b2ywa54l0wjcggs94vb7gs8khfw9li75n2sn09jyg";
+      type = "gem";
+    };
+    version = "0.3.0";
   };
   parallel = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "005shcy8dabc7lwydpkbhd3fx8bfqzvsj6g04r90mx0wky10lz84";
+      sha256 = "0055br0mibnqz0j8wvy20zry548dhkakws681bhj3ycb972awkzd";
       type = "gem";
     };
-    version = "1.13.0";
+    version = "1.20.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      type = "gem";
+    };
+    version = "3.4.1";
   };
   ruby-progressbar = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cv2ym3rl09svw8940ny67bav7b2db4ms39i4raaqzkf59jmhglk";
+      sha256 = "0cwvyb7j47m7wihpfaq7rc47zwwx9k4v7iqd9s1xch5nm53rrz40";
       type = "gem";
     };
-    version = "1.10.0";
+    version = "1.13.0";
   };
   rubyzip = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n1lb2sdwh9h27y244hxzg1lrxxg2m53pk1vq7p33bna003qkyrj";
+      sha256 = "1qxc2zxwwipm6kviiar4gfhcakpx1jdcs89v6lvzivn5hq1xk78l";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.0";
   };
   td = {
     dependencies = [
       "hirb"
       "msgpack"
       "parallel"
+      "rexml"
       "ruby-progressbar"
       "rubyzip"
       "td-client"
@@ -68,24 +102,28 @@
       "yajl-ruby"
       "zip-zip"
     ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nlxpc4nasgmv6mqanb6ag1q3wmryja2c174dzgwxngxa0y2j1yn";
+      sha256 = "1lg192z9yn0svqi57wqr5yh73b1my5jq6i1x548qd4mb5adgis72";
       type = "gem";
     };
-    version = "0.16.4";
+    version = "0.17.1";
   };
   td-client = {
     dependencies = [
       "httpclient"
       "msgpack"
     ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0j5jcsgg020cm8xarbbw67mca4k8cx5pfyd2mm3wcqrnc1cl2bgp";
+      sha256 = "080dvxd66jaxprdlqcb24c5bk13shvvvk96glxf4ia5jnl5igz07";
       type = "gem";
     };
-    version = "1.0.6";
+    version = "1.0.8";
   };
   td-logger = {
     dependencies = [
@@ -93,20 +131,24 @@
       "msgpack"
       "td-client"
     ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1y56gilaqk9a4lfhzb777ysmsq77pi1aqkr4q485a7f5dwnpwl1p";
+      sha256 = "12mpw8qcghbvzvhmfwq6l0ny1h9n5w2p450mcimfgk2z32a3g43v";
       type = "gem";
     };
-    version = "0.3.27";
+    version = "0.3.28";
   };
   yajl-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16v0w5749qjp13xhjgr2gcsvjv6mf35br7iqwycix1n2h7kfcckf";
+      sha256 = "1lni4jbyrlph7sz8y49q84pb0sbj82lgwvnjnsiv01xf26f4v5wc";
       type = "gem";
     };
-    version = "1.4.1";
+    version = "1.4.3";
   };
   zip-zip = {
     dependencies = [ "rubyzip" ];
