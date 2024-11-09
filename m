From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.keep: update ordering
Date: Sat, 09 Nov 2024 07:37:13 +0000
Message-ID: <354697.patch.2333f106ddc6@nixpkgs.nixlore.dev>
In-Reply-To: <354697@nixpkgs.nixlore.dev>
References: <354697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354697/commits/2333f106ddc60d8c20131f27cd0f835f20fdfa65
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update comment
- add blank line
---
 pkgs/development/python-modules/keep/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/keep/default.nix b/pkgs/development/python-modules/keep/default.nix
index 453a527dd50a..8c7a90216d65 100644
--- a/pkgs/development/python-modules/keep/default.nix
+++ b/pkgs/development/python-modules/keep/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
   buildPythonPackage,
+  click,
   fetchPypi,
   flit-core,
   pygithub,
-  terminaltables,
-  click,
   requests,
+  terminaltables,
 }:
 
 buildPythonPackage rec {
@@ -16,20 +16,21 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Brwvu/Zevr8sOE3KAwakDDzVMc2VoFxIb1orXAes2U0=";
+    hash = "sha256-Brwvu/Zevr8sOE3KAwakDDzVMc2VoFxIb1orXAes2U0=";
   };
 
   build-system = [ flit-core ];
 
   dependencies = [
     click
+    pygithub
     requests
     terminaltables
-    pygithub
   ];
 
-  # no tests
+  # Module no tests
   doCheck = false;
+
   pythonImportsCheck = [ "keep" ];
 
   meta = {
