From: "Iztok Fister Jr." <iztok@iztok.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.niaarm: 0.3.9 -> 0.3.12
Date: Sat, 28 Sep 2024 12:38:46 +0000
Message-ID: <345087.patch.c2fb683ac8e6@nixpkgs.nixlore.dev>
In-Reply-To: <345087@nixpkgs.nixlore.dev>
References: <345087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345087/commits/c2fb683ac8e68c5eb97ee5dcfd07b0cf11f65fc9
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niaarm/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niaarm/default.nix b/pkgs/development/python-modules/niaarm/default.nix
index 31060540d170..9295c45cd23c 100644
--- a/pkgs/development/python-modules/niaarm/default.nix
+++ b/pkgs/development/python-modules/niaarm/default.nix
@@ -6,15 +6,17 @@
   nltk,
   numpy,
   pandas,
+  plotly,
   poetry-core,
   pytestCheckHook,
   pythonOlder,
+  scikit-learn,
   tomli,
 }:
 
 buildPythonPackage rec {
   pname = "niaarm";
-  version = "0.3.9";
+  version = "0.3.12";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -23,9 +25,11 @@ buildPythonPackage rec {
     owner = "firefly-cpp";
     repo = "NiaARM";
     rev = "refs/tags/${version}";
-    hash = "sha256-J3126RSJYBCSyxoPsvsDgmx9E+9fP2h6avPiCHISL7c=";
+    hash = "sha256-rYFfLtPJgIdSjRIzDIQeHwoQm9NrI6nM3/BF7wAMr1Y=";
   };
 
+  pythonRelaxDeps = [ "scikit-learn" ];
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [
@@ -33,6 +37,8 @@ buildPythonPackage rec {
     nltk
     numpy
     pandas
+    plotly
+    scikit-learn
   ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   disabledTests = [
