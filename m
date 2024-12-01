From: "Joonas Rautiola" <joonas@rautiola.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youplot: 0.4.5 -> 0.4.6
Date: Sun, 01 Dec 2024 13:15:50 +0000
Message-ID: <360762.patch.3f94adc34362@nixpkgs.nixlore.dev>
In-Reply-To: <360762@nixpkgs.nixlore.dev>
References: <360762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360762/commits/3f94adc343621f8c2913a38499e7813976229aba
X-GitHub-Login: joinemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youplot/Gemfile.lock |  9 ++++++---
 pkgs/by-name/yo/youplot/gemset.nix   | 20 +++++++++++++++-----
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/yo/youplot/Gemfile.lock b/pkgs/by-name/yo/youplot/Gemfile.lock
index 17b8b43dfa2e..b12bb2c00944 100644
--- a/pkgs/by-name/yo/youplot/Gemfile.lock
+++ b/pkgs/by-name/yo/youplot/Gemfile.lock
@@ -1,13 +1,16 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    enumerable-statistics (2.0.7)
+    csv (3.3.0)
+    enumerable-statistics (2.0.8)
     unicode_plot (0.0.5)
       enumerable-statistics (>= 2.0.1)
-    youplot (0.4.5)
+    youplot (0.4.6)
+      csv
       unicode_plot (>= 0.0.5)
 
 PLATFORMS
+  x86_64-linux
   arm64-darwin-22
   ruby
 
@@ -15,4 +18,4 @@ DEPENDENCIES
   youplot
 
 BUNDLED WITH
-   2.5.3
+   2.5.16
diff --git a/pkgs/by-name/yo/youplot/gemset.nix b/pkgs/by-name/yo/youplot/gemset.nix
index ae8439540912..627338314559 100644
--- a/pkgs/by-name/yo/youplot/gemset.nix
+++ b/pkgs/by-name/yo/youplot/gemset.nix
@@ -1,13 +1,23 @@
 {
+  csv = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0zfn40dvgjk1xv1z8l11hr9jfg3jncwsc9yhzsz4l4rivkpivg8b";
+      type = "gem";
+    };
+    version = "3.3.0";
+  };
   enumerable-statistics = {
     groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0dlnfncz0lbyczakgdlys44pksj6h447npj665xk41b36y0lbf7f";
+      sha256 = "1cqksgv0cf69cd30kxk2r0lq1y784wn5nvlyabfqilf1vvy6j38y";
       type = "gem";
     };
-    version = "2.0.7";
+    version = "2.0.8";
   };
   unicode_plot = {
     dependencies = ["enumerable-statistics"];
@@ -21,14 +31,14 @@
     version = "0.0.5";
   };
   youplot = {
-    dependencies = ["unicode_plot"];
+    dependencies = ["csv" "unicode_plot"];
     groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0imy65wjkgdkpqfympbz8lp2ih866538vk55fwz9a909ib9sbdri";
+      sha256 = "1p1vbb7p4h5a4r2rwl64gwv6cmf350grjn97zrpjhvrjih81y3yg";
       type = "gem";
     };
-    version = "0.4.5";
+    version = "0.4.6";
   };
 }
