From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wrapio: refactor
Date: Thu, 16 May 2024 17:42:14 +0000
Message-ID: <312272.patch.a4caad4eaf2e@nixpkgs.nixlore.dev>
In-Reply-To: <312272@nixpkgs.nixlore.dev>
References: <312272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312272/commits/a4caad4eaf2ebae9dca8830fdba90d1148f5a5ed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wrapio/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wrapio/default.nix b/pkgs/development/python-modules/wrapio/default.nix
index 9227009647d1..bf1dd3f5763d 100644
--- a/pkgs/development/python-modules/wrapio/default.nix
+++ b/pkgs/development/python-modules/wrapio/default.nix
@@ -2,12 +2,13 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "wrapio";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.5";
 
@@ -16,6 +17,10 @@ buildPythonPackage rec {
     hash = "sha256-CUocIbdZ/tJQCxAHzhFpB267ynlXf8Mu+thcRRc0yeg=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   doCheck = false;
   pythonImportsCheck = [ "wrapio" ];
 
