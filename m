From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.onnx: remove useless pkgs.protobuf from inputs
Date: Thu, 31 Oct 2024 10:44:07 +0000
Message-ID: <352577.patch.d10011a5d6f3@nixpkgs.nixlore.dev>
In-Reply-To: <352577@nixpkgs.nixlore.dev>
References: <352577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352577/commits/d10011a5d6f3e342dd21bf84b480255462d705a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnx/default.nix | 7 -------
 pkgs/top-level/python-packages.nix               | 4 +---
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index ce9d31be5aa0..0af451607af3 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -8,9 +8,6 @@
   pybind11,
   setuptools,
 
-  # nativeBuildInputs
-  protobuf-core,
-
   # buildInputs
   abseil-cpp,
   protobuf,
@@ -48,10 +45,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  nativeBuildInputs = [
-    protobuf-core # `protoc` required
-  ];
-
   buildInputs = [
     abseil-cpp
     gtestStatic
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b439b90d1f37..c273612e2ec3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9338,9 +9338,7 @@ self: super: with self; {
 
   onlykey-solo-python = callPackage ../development/python-modules/onlykey-solo-python { };
 
-  onnx = callPackage ../development/python-modules/onnx {
-    protobuf-core = pkgs.protobuf;
-  };
+  onnx = callPackage ../development/python-modules/onnx { };
 
   onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common {
     inherit (pkgs) protobuf;
