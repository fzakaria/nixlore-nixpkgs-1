From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymc: 5.21.0 -> 5.21.1
Date: Fri, 07 Mar 2025 09:04:40 +0000
Message-ID: <387831.patch.9ab684efa85a@nixpkgs.nixlore.dev>
In-Reply-To: <387831@nixpkgs.nixlore.dev>
References: <387831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387831/commits/9ab684efa85aebbd93b1257f54063720fbd4ebd6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/refs/tags/v5.21.0...v5.21.1

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v5.21.1
---
 pkgs/development/python-modules/pymc/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index 6df4be544a81..63de75a4ab1c 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -22,21 +22,16 @@
 
 buildPythonPackage rec {
   pname = "pymc";
-  version = "5.21.0";
+  version = "5.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${version}";
-    hash = "sha256-AHQ1x5Adhn0wQOzh9H+m0D7JpAB2XfCU0ovgkmS+Hzc=";
+    hash = "sha256-XwStIPjhCw3Vf8jAMG7x8uc/t4h1JYTDz4Lobv/nS1g=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail ', "pytest-cov"' ""
-  '';
-
   build-system = [
     setuptools
     versioneer
