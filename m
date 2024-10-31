From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] execline: add `withDocs` flag, `execline-minimal` variant
Date: Thu, 31 Oct 2024 18:22:19 +0000
Message-ID: <352682.patch.6d26fe7beb85@nixpkgs.nixlore.dev>
In-Reply-To: <352682@nixpkgs.nixlore.dev>
References: <352682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352682/commits/6d26fe7beb85fc18c9953000b3a06a740307bb1a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/default.nix |  1 +
 .../skaware-packages/execline/default.nix     | 20 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/skaware-packages/default.nix b/pkgs/development/skaware-packages/default.nix
index 4800b6e6a854..8e4c1af6362f 100644
--- a/pkgs/development/skaware-packages/default.nix
+++ b/pkgs/development/skaware-packages/default.nix
@@ -10,6 +10,7 @@ lib.makeScope pkgs.newScope (self:
 
   # execline
   execline = callPackage ./execline { };
+  execline-minimal = callPackage ./execline { withDocs = false; };
 
   # servers & tools
   mdevd = callPackage ./mdevd { };
diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index a99f1f589264..033fc0bd6cc9 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -1,4 +1,4 @@
-{ lib, skawarePackages, skalibs }:
+{ lib, skawarePackages, skalibs, withDocs ? true }:
 
 let
   version = "2.9.6.1";
@@ -14,13 +14,17 @@ in skawarePackages.buildPackage {
   # upstream $version he tags manpages release as ${version}.1, and,
   # in case of extra fixes to manpages, new tags in form ${version}.2,
   # ${version}.3 and so on are created.
-  manpages = skawarePackages.buildManPages {
-    pname = "execline-man-pages";
-    version = "2.9.6.0.1";
-    sha256 = "sha256-0lyX3rIUZ2JqWioRSm22uDS+q9ONkwIZxfR5E2pSDC4=";
-    description = "Port of the documentation for the execline suite to mdoc";
-    maintainers = [ lib.maintainers.sternenseemann ];
-  };
+  manpages =
+    if withDocs then
+      skawarePackages.buildManPages {
+        pname = "execline-man-pages";
+        version = "2.9.6.0.1";
+        sha256 = "sha256-0lyX3rIUZ2JqWioRSm22uDS+q9ONkwIZxfR5E2pSDC4=";
+        description = "Port of the documentation for the execline suite to mdoc";
+        maintainers = [ lib.maintainers.sternenseemann ];
+      }
+    else
+      null;
 
   description = "Small scripting language, to be used in place of a shell in non-interactive scripts";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e15dae715d48..969fc44d6ab4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22862,6 +22862,7 @@ with pkgs;
 
   inherit (skawarePackages)
     execline
+    execline-minimal
     execline-man-pages
     mdevd
     nsss
