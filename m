From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonslicer: add tests and changelogs
Date: Fri, 16 Aug 2024 18:17:56 +0000
Message-ID: <335174.patch.36b15460c942@nixpkgs.nixlore.dev>
In-Reply-To: <335174@nixpkgs.nixlore.dev>
References: <335174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335174/commits/36b15460c9428f29835fbf3475ade9937b1e2e6f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonslicer/default.nix            | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jsonslicer/default.nix b/pkgs/development/python-modules/jsonslicer/default.nix
index 8f5420d194c8..a7f79e849be3 100644
--- a/pkgs/development/python-modules/jsonslicer/default.nix
+++ b/pkgs/development/python-modules/jsonslicer/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   gitUpdater,
+  pytestCheckHook,
+  unittestCheckHook,
   setuptools,
   pkg-config,
   yajl,
@@ -16,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AMDmi3";
     repo = "jsonslicer";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-nPifyqr+MaFqoCYFbFSSBDjvifpX0CFnHCdMCvhwYTA=";
   };
 
@@ -27,11 +29,19 @@ buildPythonPackage rec {
 
   buildInputs = [ yajl ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "jsonslicer" ];
+
   passthru.updateScript = gitUpdater { };
 
   meta = with lib; {
     description = "Stream JSON parser for Python";
     homepage = "https://github.com/AMDmi3/jsonslicer";
+    changelog = "https://github.com/AMDmi3/jsonslicer/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ jopejoe1 ];
   };
