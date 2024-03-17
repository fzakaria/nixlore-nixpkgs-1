From: "Max Kochurov" <maxim.v.kochurov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.pymc: 5.12.0 -> 5.13.1
Date: Sun, 17 Mar 2024 14:23:51 +0000
Message-ID: <296665.patch.b7dc83641c6c@nixpkgs.nixlore.dev>
In-Reply-To: <296665@nixpkgs.nixlore.dev>
References: <296665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296665/commits/b7dc83641c6c6dcb057cf357b7d6fcff78b26661
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymc/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index 007a86f3b7c8..b5f645f778cc 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -3,29 +3,34 @@
 , buildPythonPackage
 , cachetools
 , cloudpickle
-, fastprogress
 , fetchFromGitHub
 , numpy
 , pytensor
 , pythonOlder
 , scipy
 , typing-extensions
+, setuptools
+, rich
 }:
 
 buildPythonPackage rec {
   pname = "pymc";
-  version = "5.12.0";
+  version = "5.13.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     rev = "refs/tags/v${version}";
-    hash = "sha256-m8PiEktvrfa5E71s6aPf42l9Iig0YBnand0F725dj2U=";
+    hash = "sha256-SSAn7nbKhXGeEvASKQITUs3+ix3j37u9JTkNiG+1tZ0=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail ', "pytest-cov"' ""
@@ -35,7 +40,7 @@ buildPythonPackage rec {
     arviz
     cachetools
     cloudpickle
-    fastprogress
+    rich
     numpy
     pytensor
     scipy
