From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.clarifai: 9.11.1 -> 10.0.1
Date: Tue, 23 Jan 2024 09:19:22 +0000
Message-ID: <283165.patch.d6d7eace8047@nixpkgs.nixlore.dev>
In-Reply-To: <283165@nixpkgs.nixlore.dev>
References: <283165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283165/commits/d6d7eace804782f492b903653d790b9d549f5fe4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Clarifai/clarifai-python/compare/refs/tags/9.11.1...10.0.1

Changelog: https://github.com/Clarifai/clarifai-python/releases/tag/refs/tags/10.0.1
---
 .../python-modules/clarifai/default.nix        | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clarifai/default.nix b/pkgs/development/python-modules/clarifai/default.nix
index 2564b168cfe7..b643aa696cf0 100644
--- a/pkgs/development/python-modules/clarifai/default.nix
+++ b/pkgs/development/python-modules/clarifai/default.nix
@@ -2,11 +2,15 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
+, pythonRelaxDepsHook
 , setuptools
 , clarifai-grpc
+, llama-index
 , numpy
 , opencv4
+, pandas
 , pillow
+, pypdf
 , pyyaml
 , rich
 , schema
@@ -17,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "clarifai";
-  version = "9.11.1";
+  version = "10.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -26,23 +30,31 @@ buildPythonPackage rec {
     owner = "Clarifai";
     repo = "clarifai-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-fVari/SnrUnEbrYefV9j2yA/EMJoGiLOV7q/DrS0AQ8=";
+    hash = "sha256-7y/PoQ1zRdbnNKQii6JUouXBuvgNSZm222RkNTAN+Y8=";
   };
 
   nativeBuildInputs = [
     setuptools
+    pythonRelaxDepsHook
+  ];
+
+  pythonRemoveDeps = [
+    "opencv-python"
   ];
 
   propagatedBuildInputs = [
     clarifai-grpc
+    pandas
     numpy
     tqdm
     opencv4
     tritonclient
     rich
+    pyyaml
     schema
     pillow
-    pyyaml
+    llama-index
+    pypdf
   ];
 
   nativeCheckInputs = [
