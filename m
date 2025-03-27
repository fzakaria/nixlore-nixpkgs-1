From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.setuptools: 75.8.2 -> 78.1.0
Date: Thu, 27 Mar 2025 00:10:10 +0000
Message-ID: <393554.patch.89edf370bdf0@nixpkgs.nixlore.dev>
In-Reply-To: <393554@nixpkgs.nixlore.dev>
References: <393554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393554/commits/89edf370bdf0c0dc66673e0697acb2609ce0d62f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pypa/setuptools/compare/refs/tags/v75.8.2...v78.1.0

Changelog: https://setuptools.pypa.io/en/stable/history.html#v78-1-0
---
 pkgs/development/python-modules/setuptools/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index c4ffa9e95b14..3629d5a3aa2d 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -5,27 +5,24 @@
   distutils,
   fetchFromGitHub,
   python,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "setuptools";
-  version = "75.8.2";
-  format = "pyproject";
+  version = "78.1.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "setuptools";
     tag = "v${version}";
-    hash = "sha256-nD6c2JOjBL/SfgNchBlNasuwnrRl6XIuppjOt6Hr7CE=";
+    hash = "sha256-6vJ7nzpbm34cpso21Pnh9Ej9AhJa+4/K22XrwuF0R3k=";
   };
 
   patches = [
     ./tag-date.patch
   ];
 
-  nativeBuildInputs = [ wheel ];
-
   preBuild = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
     export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
   '';
