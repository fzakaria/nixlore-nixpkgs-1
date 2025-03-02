From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.wrapcco: init at 0.1.3
Date: Sun, 02 Mar 2025 20:47:54 +0000
Message-ID: <385673.c2692900460@nixpkgs.nixlore.dev>
In-Reply-To: <385673@nixpkgs.nixlore.dev>
References: <385673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385673#issuecomment-2692900460
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- a/pkgs/development/python-modules/wrapcco/default.nix
+++ b/pkgs/development/python-modules/wrapcco/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   numpy,
   setuptools,
 }:
@@ -11,17 +11,26 @@ buildPythonPackage rec {
   version = "0.1.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-nts5cujixB+PfAf9Fk7kOXW4BeI/0q5GYTthCI76ZOA=";
+  src = fetchFromGitHub {
+    owner = "H3cth0r";
+    repo = "wrapc.co";
+    tag = "v${version}";
+    hash = "sha256-uS5lhv0HN0UO2n+/P1j0zaLL0Pt+aV+LCdjobVDTG0o=";
   };
 
   build-system = [ setuptools ];
+
   dependencies = [
     numpy
     setuptools
   ];
 
+  # TODO: add comment about this
+  # something along the lines of "require non trivial test setup", etc.
+  doCheck = false;
+
+  pythonImportsCheck = [ "wrapcco" ];
+
   meta = {
     description = "Supercharge Python with C++ extensions!";
     homepage = "https://github.com/H3cth0r/wrapc.co";
```
