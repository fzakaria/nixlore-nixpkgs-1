From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-stubs: 4.2.7 -> 5.0.2
Date: Fri, 21 Jun 2024 04:37:11 +0000
Message-ID: <321421.patch.0e0a79106030@nixpkgs.nixlore.dev>
In-Reply-To: <321421@nixpkgs.nixlore.dev>
References: <321421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321421/commits/0e0a7910603098f10e49722fbe3460c0170ab829
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-stubs/default.nix   | 35 ++++++++++---------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/django-stubs/default.nix b/pkgs/development/python-modules/django-stubs/default.nix
index dfae4891d542..766980d9e691 100644
--- a/pkgs/development/python-modules/django-stubs/default.nix
+++ b/pkgs/development/python-modules/django-stubs/default.nix
@@ -1,29 +1,30 @@
-{
-  lib,
-  buildPythonPackage,
-  django,
-  django-stubs-ext,
-  fetchPypi,
-  mypy,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  tomli,
-  types-pytz,
-  types-pyyaml,
-  typing-extensions,
+{ lib
+, buildPythonPackage
+, django
+, django-stubs-ext
+, fetchPypi
+, mypy
+, pytestCheckHook
+, pythonOlder
+, setuptools
+, tomli
+, types-pytz
+, types-pyyaml
+, typing-extensions
+,
 }:
 
 buildPythonPackage rec {
   pname = "django-stubs";
-  version = "4.2.7";
+  version = "5.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-jM0v9O5a3yK547expRbS4cIZHp2U5nLDXMK8PdYeD2s=";
+    inherit version;
+    pname = "django_stubs";
+    hash = "sha256-I2vFYG5WB8uWj5K2SEcfntqkYad0vAE7+ea/+HMPa98=";
   };
 
   nativeBuildInputs = [ setuptools ];
