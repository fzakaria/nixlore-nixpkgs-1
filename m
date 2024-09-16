From: "brprice" <ben@brprice.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] papertrail: 0.10.1 -> 0.11.2
Date: Mon, 16 Sep 2024 12:30:49 +0000
Message-ID: <342289.patch.ebb35da60b9c@nixpkgs.nixlore.dev>
In-Reply-To: <342289@nixpkgs.nixlore.dev>
References: <342289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342289/commits/ebb35da60b9c89323812315a530b2ccbe728e697
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/papertrail/Gemfile.lock |  4 ++--
 pkgs/tools/text/papertrail/gemset.nix   | 11 +++++++++--
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/papertrail/Gemfile.lock b/pkgs/tools/text/papertrail/Gemfile.lock
index 37cd23eab6f5..5c3d3f0aa3c5 100644
--- a/pkgs/tools/text/papertrail/Gemfile.lock
+++ b/pkgs/tools/text/papertrail/Gemfile.lock
@@ -3,7 +3,7 @@ GEM
   specs:
     ansi (1.5.0)
     chronic (0.10.2)
-    papertrail (0.10.1)
+    papertrail (0.11.2)
       ansi (~> 1.5)
       chronic (~> 0.10)
 
@@ -14,4 +14,4 @@ DEPENDENCIES
   papertrail
 
 BUNDLED WITH
-   2.1.4
+   2.5.16
diff --git a/pkgs/tools/text/papertrail/gemset.nix b/pkgs/tools/text/papertrail/gemset.nix
index dcdfcdf7ea58..abfbed17a987 100644
--- a/pkgs/tools/text/papertrail/gemset.nix
+++ b/pkgs/tools/text/papertrail/gemset.nix
@@ -1,5 +1,7 @@
 {
   ansi = {
+    groups = ["default"];
+    platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
       sha256 = "14ims9zfal4gs2wpx2m5rd8zsrl2k794d359shkrsgg3fhr2a22l";
@@ -8,6 +10,8 @@
     version = "1.5.0";
   };
   chronic = {
+    groups = ["default"];
+    platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
       sha256 = "1hrdkn4g8x7dlzxwb1rfgr8kw3bp4ywg5l4y4i9c2g5cwv62yvvn";
@@ -16,11 +20,14 @@
     version = "0.10.2";
   };
   papertrail = {
+    dependencies = ["ansi" "chronic"];
+    groups = ["default"];
+    platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0vb7bh7qh5hr4v3w711bl0yrr3rlhz5c3h3qx3fq31dr5y4100v7";
+      sha256 = "170zhgahrgpwj4cb9xj8104yqcf9gva8qk5vqpmw3g8rq29jxshy";
       type = "gem";
     };
-    version = "0.10.1";
+    version = "0.11.2";
   };
 }
