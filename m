From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.terminaltexteffects: 0.10.1 -> 0.11.0
Date: Fri, 21 Jun 2024 09:51:18 +0000
Message-ID: <321471.patch.7da593f5797c@nixpkgs.nixlore.dev>
In-Reply-To: <321471@nixpkgs.nixlore.dev>
References: <321471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321471/commits/7da593f5797c0e9a4ef51ac990a4c2562d5b1545
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/terminaltexteffects/default.nix  | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/terminaltexteffects/default.nix b/pkgs/development/python-modules/terminaltexteffects/default.nix
index 78310f2fd967..7b5588d3544d 100644
--- a/pkgs/development/python-modules/terminaltexteffects/default.nix
+++ b/pkgs/development/python-modules/terminaltexteffects/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   poetry-core,
   pytestCheckHook,
   pythonOlder,
@@ -14,14 +14,17 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.8";
 
-   # no tests on pypi, no tags on github
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-FDDLc7oAOgSpaxmuS6Wzej+vEOuSx3WT2ntpfoET3LI=";
+  src = fetchFromGitHub {
+    owner = "ChrisBuilds";
+    repo = "terminaltexteffects";
+    rev = "refs/tags/release-${version}";
+    hash = "sha256-4stpAFCNgE5gWBkL4Unpai2Lq7hnQPZSshy5vo7AU1E=";
   };
 
   build-system = [ poetry-core ];
 
+  doCheck = false;
+
   pythonImportsCheck = [ "terminaltexteffects" ];
 
   meta = with lib; {
