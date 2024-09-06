From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.devpi-common: refactor
Date: Fri, 06 Sep 2024 14:01:16 +0000
Message-ID: <340099.patch.522317f121a1@nixpkgs.nixlore.dev>
In-Reply-To: <340099@nixpkgs.nixlore.dev>
References: <340099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340099/commits/522317f121a1cb10317939dbae1507880f8e26f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add missing packaging-legacy
---
 .../python-modules/devpi-common/default.nix      | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index e83e9d88d724..218db0fe558d 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  lazy,
+  packaging-legacy,
+  pytestCheckHook,
   pythonOlder,
-  setuptools,
-  setuptools-changelog-shortener,
   requests,
+  setuptools-changelog-shortener,
+  setuptools,
   tomli,
-  pytestCheckHook,
-  lazy,
 }:
 
 buildPythonPackage rec {
@@ -24,14 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-I1oKmkXJblTGC6a6L3fYVs+Q8aacG+6UmIfp7cA6Qcw=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-changelog-shortener
   ];
 
-  propagatedBuildInputs = [
-    requests
+  dependencies = [
     lazy
+    packaging-legacy
+    requests
     tomli
   ];
 
