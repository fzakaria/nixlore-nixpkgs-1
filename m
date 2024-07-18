From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyhanko: 0.21.0 -> 0.25.1
Date: Thu, 18 Jul 2024 09:39:08 +0000
Message-ID: <328129.patch.99a6268316d6@nixpkgs.nixlore.dev>
In-Reply-To: <328129@nixpkgs.nixlore.dev>
References: <328129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328129/commits/99a6268316d69fdd0f2f1e239e1344491d1064ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MatthiasValvekens/pyHanko/compare/refs/tags/v0.21.0...v0.25.1

Changelog: https://github.com/MatthiasValvekens/pyHanko/blob/v0.25.1/docs/changelog.rst
---
 .../python-modules/pyhanko/default.nix        | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 8b18971d4af3..947f3911ce3d 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -19,7 +19,6 @@
   python-pae,
   python-pkcs11,
   pythonOlder,
-  pytz,
   pyyaml,
   qrcode,
   requests,
@@ -27,13 +26,12 @@
   setuptools,
   tzlocal,
   uharfbuzz,
-  wheel,
   xsdata,
 }:
 
 buildPythonPackage rec {
   pname = "pyhanko";
-  version = "0.21.0";
+  version = "0.25.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -42,25 +40,16 @@ buildPythonPackage rec {
     owner = "MatthiasValvekens";
     repo = "pyHanko";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+RlrXuKMY89mO4iuFw7RLQABy+wLrAeHlEvTDCpBSqU=";
+    hash = "sha256-keWAiqwaMZYh92B0mlR4+jjxBKLOAJ9Kgc0l0GiIQbc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace ' "pytest-runner",' ""
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     asn1crypto
     click
     cryptography
     pyhanko-certvalidator
-    pytz
     pyyaml
     qrcode
     requests
