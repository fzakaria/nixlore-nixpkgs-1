From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] sourcehut.scmsrht: 0.22.24 -> 0.22.28
Date: Sun, 04 May 2025 20:24:41 +0000
Message-ID: <404203.patch.4c1ad38c74b8@nixpkgs.nixlore.dev>
In-Reply-To: <404203@nixpkgs.nixlore.dev>
References: <404203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404203/commits/4c1ad38c74b851ef00d03ec2a8f42fffd1e84338
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/sourcehut/scm.nix             | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/scm.nix b/pkgs/applications/version-management/sourcehut/scm.nix
index cdccbe1a56e6..0a9bf574620f 100644
--- a/pkgs/applications/version-management/sourcehut/scm.nix
+++ b/pkgs/applications/version-management/sourcehut/scm.nix
@@ -6,12 +6,12 @@
   pyyaml,
   buildsrht,
   pythonOlder,
-  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "scmsrht";
-  version = "0.22.24";
+  version = "0.22.28";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,11 +20,11 @@ buildPythonPackage rec {
     owner = "~sircmpwn";
     repo = "scm.sr.ht";
     rev = version;
-    hash = "sha256-9IgMmYzInfrten7z8bznlSFJlUjHf3k3z76lkP6tP50=";
+    hash = "sha256-+zxqiz5yPpgTwAw7w8GqJFb3OCcJEH/UhS5u2Xs7pzo=";
   };
 
   nativeBuildInputs = [
-    setuptools
+    setuptools-scm
   ];
 
   propagatedBuildInputs = [
@@ -33,9 +33,7 @@ buildPythonPackage rec {
     buildsrht
   ];
 
-  preBuild = ''
-    export PKGVER=${version}
-  '';
+  env.PKGVER = version;
 
   pythonImportsCheck = [ "scmsrht" ];
 
