From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.arelle: remove obsolete patch
Date: Thu, 14 Nov 2024 09:56:08 +0000
Message-ID: <355874.patch.f7198d861220@nixpkgs.nixlore.dev>
In-Reply-To: <355874@nixpkgs.nixlore.dev>
References: <355874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355874/commits/f7198d861220fdcfa52b6c8ad93743f6d631e389
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arelle/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 0b5c3cbcf1e1..6e20880ff841 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -63,12 +63,6 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml --replace-fail \
         'requires = ["setuptools~=73.0", "wheel~=0.44", "setuptools_scm[toml]~=8.1"]' \
         'requires = ["setuptools", "wheel", "setuptools_scm[toml]"]'
-
-    # Darwin currently doesn't have the native `_decimal` module
-    # Instead, we'll use the wrapper `decimal` module that can fall back to python based implementation
-    # These lines can be removed after https://github.com/NixOS/nixpkgs/pull/354125 hits master
-    substituteInPlace arelle/Validate{DuplicateFacts,XbrlCalcs}.py tests/unit_tests/arelle/test_{xmlvalidate,validatexbrlcalcs}.py  \
-        --replace-fail 'from _decimal import' 'from decimal import'
   '';
 
   build-system = [
