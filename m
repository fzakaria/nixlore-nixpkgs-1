From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/34] codespell: Make python module in python3Packages
Date: Sat, 09 Nov 2024 20:02:23 +0000
Message-ID: <354836.patch.3d73d00cc9a8@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/3d73d00cc9a84ead26fc2a649bee8aa23194d3fc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codespell/package.nix | 8 ++++----
 pkgs/top-level/python-packages.nix    | 4 ++++
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codespell/package.nix b/pkgs/by-name/co/codespell/package.nix
index d46e98116855..64bc8f741feb 100644
--- a/pkgs/by-name/co/codespell/package.nix
+++ b/pkgs/by-name/co/codespell/package.nix
@@ -2,10 +2,10 @@
   lib,
   fetchFromGitHub,
   aspellDicts,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "codespell";
   version = "2.3.0";
   format = "pyproject";
@@ -17,11 +17,11 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-X3Pueu0E7Q57sbKSXqCZki4/PUb1WyWk/Zmj+lhVTM8=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
+  nativeBuildInputs = with python3Packages; [
     setuptools-scm
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     aspell-python
     chardet
     pytestCheckHook
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1503e3ff24a0..cd299e6d1e9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2500,6 +2500,10 @@ self: super: with self; {
 
   codepy = callPackage ../development/python-modules/codepy { };
 
+  codespell = toPythonModule (pkgs.codespell.override {
+    python3Packages = self;
+  });
+
   cogapp = callPackage ../development/python-modules/cogapp { };
 
   coinmetrics-api-client = callPackage ../development/python-modules/coinmetrics-api-client { };
