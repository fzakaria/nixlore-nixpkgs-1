From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.jaxopt: 0.8.3 -> 0.8.4
Date: Thu, 10 Apr 2025 18:56:43 +0000
Message-ID: <397777.patch.e1c64c34cbb9@nixpkgs.nixlore.dev>
In-Reply-To: <397777@nixpkgs.nixlore.dev>
References: <397777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397777/commits/e1c64c34cbb9fef4171f5f5c5ea6ce98d1c486dc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jaxopt/compare/refs/tags/jaxopt-v0.8.3...jaxopt-v0.8.4

Changelog: https://github.com/google/jaxopt/releases/tag/jaxopt-v0.8.4
---
 .../python-modules/jaxopt/default.nix         | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index c8ada5b43e31..90dff56e0cf9 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools,
@@ -24,32 +23,16 @@
 
 buildPythonPackage rec {
   pname = "jaxopt";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "jaxopt";
     tag = "jaxopt-v${version}";
-    hash = "sha256-T/BHSnuk3IRuLkBj3Hvb/tFIb7Au25jjQtvwL28OU1U=";
+    hash = "sha256-StuI9Z9wRjuvjsGoQUkcjoKbR6hNkGmOcddUc18yO3I=";
   };
 
-  patches = [
-    # fix failing tests from scipy 1.12 update
-    # https://github.com/google/jaxopt/pull/574
-    (fetchpatch {
-      name = "scipy-1.12-fix-tests.patch";
-      url = "https://github.com/google/jaxopt/commit/48b09dc4cc93b6bc7e6764ed5d333f9b57f3493b.patch";
-      hash = "sha256-v+617W7AhxA1Dzz+DBtljA4HHl89bRTuGi1QfatobNY=";
-    })
-    # fix invalid string escape sequences
-    (fetchpatch {
-      name = "fix-escape-sequences.patch";
-      url = "https://github.com/google/jaxopt/commit/f5bb530f5f000d0739c9b26eee2d32211eb99f40.patch";
-      hash = "sha256-E0ZXIfzWxKHuiBn4lAWf7AjNtll7OJU/NGZm6PTmhzo=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
