From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.labgrid: refactor
Date: Mon, 12 Aug 2024 14:52:16 +0000
Message-ID: <334158.patch.ac8470c1ce70@nixpkgs.nixlore.dev>
In-Reply-To: <334158@nixpkgs.nixlore.dev>
References: <334158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334158/commits/ac8470c1ce70cb66aeac851f9f9675545e1a5efe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/labgrid/default.nix        | 25 ++++---------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index f81fe0c2305a..955f62b568d8 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -8,7 +8,6 @@
   lib,
   mock,
   openssh,
-  packaging,
   pexpect,
   psutil,
   pyserial,
@@ -21,13 +20,13 @@
   requests,
   setuptools,
   setuptools-scm,
-  wheel,
   xmodem,
 }:
 
 buildPythonPackage rec {
   pname = "labgrid";
   version = "24.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "labgrid-project";
@@ -36,20 +35,16 @@ buildPythonPackage rec {
     hash = "sha256-XlndAmLkDjb4S2BD85noTMJCeqa5srZocjgg1x6Ry/g=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
-  pyproject = true;
-
-  propagatedBuildInputs = [
+  dependencies = [
     ansicolors
     attrs
     autobahn
     jinja2
-    packaging
     pexpect
     pyserial
     pyudev
@@ -59,20 +54,10 @@ buildPythonPackage rec {
     xmodem
   ];
 
-  pythonRelaxDeps = [
-    "attrs"
-    "autobahn"
-    "jinja2"
-    "packaging"
-    "pexpect"
-    "pytest"
-    "pyudev"
-    "requests"
-    "xmodem"
-  ];
-
   pythonRemoveDeps = [ "pyserial-labgrid" ];
 
+  pythonImportsCheck = [ "labgrid" ];
+
   nativeCheckInputs = [
     mock
     openssh
