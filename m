From: "rlwrnc" <raymond.lawrence@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceedling: 0.31.0 -> 1.0.0
Date: Thu, 16 Jan 2025 15:44:12 +0000
Message-ID: <374328.patch.f0acf2bb1783@nixpkgs.nixlore.dev>
In-Reply-To: <374328@nixpkgs.nixlore.dev>
References: <374328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374328/commits/f0acf2bb17839c2d16b25184cf91c2729c80f4e1
X-GitHub-Login: rlwrnc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ceedling/Gemfile.lock | 18 +++++---
 pkgs/development/tools/ceedling/default.nix  |  2 +
 pkgs/development/tools/ceedling/gemset.nix   | 46 +++++++++++++++++---
 3 files changed, 55 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/ceedling/Gemfile.lock b/pkgs/development/tools/ceedling/Gemfile.lock
index 2709a0edab5f..8bfdb142d5bc 100644
--- a/pkgs/development/tools/ceedling/Gemfile.lock
+++ b/pkgs/development/tools/ceedling/Gemfile.lock
@@ -1,21 +1,29 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    ceedling (0.31.1)
+    ceedling (1.0.0)
       constructor (~> 2)
       deep_merge (~> 1.2)
+      diy (~> 1.1)
       rake (>= 12, < 14)
-      thor (~> 0.14)
+      thor (~> 1.3)
+      unicode-display_width (~> 3.1)
     constructor (2.0.0)
     deep_merge (1.2.2)
-    rake (13.0.6)
-    thor (0.20.3)
+    diy (1.1.2)
+      constructor (>= 1.0.0)
+    rake (13.2.1)
+    thor (1.3.2)
+    unicode-display_width (3.1.4)
+      unicode-emoji (~> 4.0, >= 4.0.4)
+    unicode-emoji (4.0.4)
 
 PLATFORMS
+  ruby
   x86_64-linux
 
 DEPENDENCIES
   ceedling
 
 BUNDLED WITH
-   2.4.17
+   2.5.22
diff --git a/pkgs/development/tools/ceedling/default.nix b/pkgs/development/tools/ceedling/default.nix
index 798369fb7205..db2dc2641fde 100644
--- a/pkgs/development/tools/ceedling/default.nix
+++ b/pkgs/development/tools/ceedling/default.nix
@@ -13,5 +13,7 @@ bundlerApp {
     homepage = "http://www.throwtheswitch.org/ceedling";
     license = licenses.mit;
     platforms = platforms.unix;
+    maintainers = [ maintainers.rlwrnc ];
+    mainProgram = "ceedling";
   };
 }
diff --git a/pkgs/development/tools/ceedling/gemset.nix b/pkgs/development/tools/ceedling/gemset.nix
index 953161915e61..e1fc919025ba 100644
--- a/pkgs/development/tools/ceedling/gemset.nix
+++ b/pkgs/development/tools/ceedling/gemset.nix
@@ -3,17 +3,19 @@
     dependencies = [
       "constructor"
       "deep_merge"
+      "diy"
       "rake"
       "thor"
+      "unicode-display_width"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jjvz14dg85v8c4raxvk618rq7f6kyna5148901xciz2zjpm3bri";
+      sha256 = "1c6f8gypc86rc7ww3c2lcqy0z08ksdzjdw0zkdd9whairx6flhvl";
       type = "gem";
     };
-    version = "0.31.1";
+    version = "1.0.0";
   };
   constructor = {
     groups = [ "default" ];
@@ -35,24 +37,56 @@
     };
     version = "1.2.2";
   };
+  diy = {
+    dependencies = [ "constructor" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1gsgx4fi8yzjzafgsqcyjrj4wd8l0j07kkcp7w9pbfw7ay3glm79";
+      type = "gem";
+    };
+    version = "1.1.2";
+  };
   rake = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15whn7p9nrkxangbs9hh75q585yfn66lv0v2mhj6q6dl6x8bzr2w";
+      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
       type = "gem";
     };
-    version = "13.0.6";
+    version = "13.2.1";
   };
   thor = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yhrnp9x8qcy5vc7g438amd5j9sw83ih7c30dr6g6slgw9zj3g29";
+      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
+      type = "gem";
+    };
+    version = "1.3.2";
+  };
+  unicode-display_width = {
+    dependencies = [ "unicode-emoji" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1has87asspm6m9wgqas8ghhhwyf2i1yqrqgrkv47xw7jq3qjmbwc";
+      type = "gem";
+    };
+    version = "3.1.4";
+  };
+  unicode-emoji = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ajk6rngypm3chvl6r0vwv36q1931fjqaqhjjya81rakygvlwb1c";
       type = "gem";
     };
-    version = "0.20.3";
+    version = "4.0.4";
   };
 }
