From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graylog-5_1: remove
Date: Sun, 24 Nov 2024 18:25:53 +0000
Message-ID: <358780.patch.7eed7c8da606@nixpkgs.nixlore.dev>
In-Reply-To: <358780@nixpkgs.nixlore.dev>
References: <358780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358780/commits/7eed7c8da606a38083a3d750f018236d3484f859
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Graylog 5.1 seems discontinued since May 2024.
https://endoflife.date/graylog
---
 pkgs/tools/misc/graylog/5.1.nix     | 10 ----------
 pkgs/tools/misc/graylog/plugins.nix |  4 ++--
 pkgs/top-level/aliases.nix          |  1 +
 pkgs/top-level/all-packages.nix     |  4 +---
 4 files changed, 4 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/tools/misc/graylog/5.1.nix

diff --git a/pkgs/tools/misc/graylog/5.1.nix b/pkgs/tools/misc/graylog/5.1.nix
deleted file mode 100644
index e20bb9a14bf3..000000000000
--- a/pkgs/tools/misc/graylog/5.1.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ callPackage, lib, ... }:
-let
-  buildGraylog = callPackage ./graylog.nix { };
-in
-buildGraylog {
-  version = "5.1.13";
-  hash = "sha256-qjNJ51EbPjtDR5h4DElpSblj/c8WarXxPfcLTuTx5AQ=";
-  maintainers = [ lib.maintainers.f2k1de ];
-  license = lib.licenses.sspl;
-}
diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
index 3f5229549c8d..d86a66ca71b4 100644
--- a/pkgs/tools/misc/graylog/plugins.nix
+++ b/pkgs/tools/misc/graylog/plugins.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, unzip, graylog-5_1 }:
+{ lib, stdenv, fetchurl, unzip, graylogPackage }:
 
 let
   inherit (lib)
@@ -22,7 +22,7 @@ let
       dontUnpack = true;
       nativeBuildInputs = [ unzip ];
       meta = a.meta // {
-        platforms = graylog-5_1.meta.platforms;
+        platforms = graylogPackage.meta.platforms;
         maintainers = (a.meta.maintainers or []) ++ [ maintainers.fadenb ];
         sourceProvenance = with sourceTypes; [ binaryBytecode ];
       };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fa8a07f695dd..f0683eb1471a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -545,6 +545,7 @@ mapAliases {
   graylog-4_3 = throw "graylog 4.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 4.x to latest series."; # Added 2023-10-09
   graylog-5_0 = throw "graylog 5.0.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 5.0.x to latest series."; # Added 2024-02-15
   green-pdfviewer = throw "'green-pdfviewer' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
+  graylog-5_1 = throw "graylog 5.1.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 5.1.x to latest series."; # Added 2024-10-16
   gringo = clingo; # added 2022-11-27
   grub2_full = grub2; # Added 2022-11-18
   gtetrinet = throw "'gtetrinet' has been removed because it depends on GNOME 2 libraries"; # Added 2024-06-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01119dedd5df..1745320c90ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3528,14 +3528,12 @@ with pkgs;
 
   grails = callPackage ../development/web/grails { jdk = null; };
 
-  graylog-5_1 = callPackage ../tools/misc/graylog/5.1.nix { };
-
   graylog-5_2 = callPackage ../tools/misc/graylog/5.2.nix { };
 
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
 
   graylogPlugins = recurseIntoAttrs (
-    callPackage ../tools/misc/graylog/plugins.nix { }
+    callPackage ../tools/misc/graylog/plugins.nix { graylogPackage = graylog-6_0; }
   );
 
   graphviz = callPackage ../tools/graphics/graphviz {
