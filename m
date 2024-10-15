From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnx: fix build failure
Date: Tue, 15 Oct 2024 20:19:26 +0000
Message-ID: <348873.patch.7487fcbaefab@nixpkgs.nixlore.dev>
In-Reply-To: <348873@nixpkgs.nixlore.dev>
References: <348873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348873/commits/7487fcbaefabc491e39600c5d1d2601c3cd02979
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protoc is needed at build time and it wasn't a native build input
previously.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/python-modules/onnx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index f8bdd75368a1..5738efd6cf83 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
 
   build-system = [
     cmake
+    protobuf_21
     pybind11
   ];
 
@@ -51,7 +52,6 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    protobuf_21
     protobuf
     numpy
     typing-extensions
