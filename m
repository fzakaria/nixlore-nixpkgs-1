From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.transforms3d: 0.4.1 -> 0.4.2
Date: Sun, 29 Dec 2024 01:53:32 +0000
Message-ID: <368975.patch.a9803a28afd3@nixpkgs.nixlore.dev>
In-Reply-To: <368975@nixpkgs.nixlore.dev>
References: <368975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368975/commits/a9803a28afd318ffe36b947a3a3761da072f87c5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks the package due to added numpy 2.x support.
---
 .../python-modules/transforms3d/default.nix   | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/transforms3d/default.nix b/pkgs/development/python-modules/transforms3d/default.nix
index 154badcbaa3a..4550649e6392 100644
--- a/pkgs/development/python-modules/transforms3d/default.nix
+++ b/pkgs/development/python-modules/transforms3d/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  setuptools,
+  versioneer,
   pytestCheckHook,
   numpy,
   scipy,
@@ -11,32 +13,39 @@
 
 buildPythonPackage rec {
   pname = "transforms3d";
-  version = "0.4.1";
-  format = "setuptools";
+  version = "0.4.2";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "matthew-brett";
     repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-GgnjvwAfyxnDfBGvgMFIPPbR88BWFiNGrScVORygq94=";
+    tag = version;
+    hash = "sha256-9wICu7zNYF54e6xcDpZxqctB4GVu5Knf79Z36016Rpw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [
     numpy
-    sympy
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     scipy
+    sympy
   ];
+
   pythonImportsCheck = [ "transforms3d" ];
 
   meta = with lib; {
     homepage = "https://matthew-brett.github.io/transforms3d";
     description = "Convert between various geometric transformations";
+    changelog = "https://github.com/matthew-brett/transforms3d/blob/main/Changelog";
     license = licenses.bsd2;
     maintainers = with maintainers; [ bcdarwin ];
   };
