From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] hunspell: add pkg-config checks
Date: Sun, 23 Mar 2025 17:59:52 +0000
Message-ID: <392466.patch.f2e207748033@nixpkgs.nixlore.dev>
In-Reply-To: <392466@nixpkgs.nixlore.dev>
References: <392466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392466/commits/f2e207748033e14b59e11f8ba459ca123abab5dd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19d87f28e7f16a4f024092bc072a6b65fc7738e9)
---
 .../libraries/hunspell/default.nix            | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index e7d4e26f0ab4..b061cc85031b 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -5,9 +5,11 @@
   fetchFromGitHub,
   ncurses,
   readline,
+  testers,
+  validatePkgConfig,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hunspell";
   version = "1.7.2";
 
@@ -21,7 +23,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "hunspell";
     repo = "hunspell";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-x2FXxnVIqsf5/UEQcvchAndXBv/3mW8Z55djQAFgNA8=";
   };
 
@@ -33,7 +35,10 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    validatePkgConfig
+  ];
 
   buildInputs = [
     ncurses
@@ -49,6 +54,12 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    };
+  };
+
   meta = {
     description = "Spell checker";
     longDescription = ''
@@ -80,5 +91,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "hunspell";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "hunspell" ];
   };
-}
+})
