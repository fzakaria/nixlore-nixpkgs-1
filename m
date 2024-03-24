From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.keyring: 24.3.1 -> 25.0.0
Date: Sun, 24 Mar 2024 18:33:06 +0000
Message-ID: <298705.patch.6a632ddf222c@nixpkgs.nixlore.dev>
In-Reply-To: <298705@nixpkgs.nixlore.dev>
References: <298705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298705/commits/6a632ddf222c4e0ce2174dd16296dde99357ee89
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jaraco/keyring/blob/v25.0.0/NEWS.rst
---
 .../python-modules/keyring/default.nix            | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index ba2c56d99682..7182165cb660 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -9,6 +9,8 @@
 , importlib-metadata
 , dbus-python
 , jaraco-classes
+, jaraco-context
+, jaraco-functools
 , jeepney
 , secretstorage
 , pytestCheckHook
@@ -16,23 +18,28 @@
 
 buildPythonPackage rec {
   pname = "keyring";
-  version = "24.3.1";
+  version = "25.0.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wzJ7b/r8DovvvbWXys20ko/+XBIS92RfGG5tmVeomNs=";
+    hash = "sha256-/AJO1Tx+oJDjByPmvYL1ijncJdmmeX2GYgPs0O5jBss=";
   };
 
+  build-system = [
+    setuptools-scm
+  ];
+
   nativeBuildInputs = [
     installShellFiles
-    setuptools-scm
     shtab
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jaraco-classes
+    jaraco-context
+    jaraco-functools
   ] ++ lib.optionals stdenv.isLinux [
     jeepney
     secretstorage
