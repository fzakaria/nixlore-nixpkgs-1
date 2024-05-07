From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.onnxruntime-genai: fix missing dependencies
Date: Tue, 07 May 2024 16:29:25 +0000
Message-ID: <309883.patch.cc2a0a901ae3@nixpkgs.nixlore.dev>
In-Reply-To: <309883@nixpkgs.nixlore.dev>
References: <309883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309883/commits/cc2a0a901ae3b3dc7a5e468a9f4829a5f8927e77
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime-genai/package.nix                 | 2 +-
 pkgs/development/python-modules/onnxruntime-genai/default.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime-genai/package.nix b/pkgs/by-name/on/onnxruntime-genai/package.nix
index eb51b4e002c4..31050e5e5243 100644
--- a/pkgs/by-name/on/onnxruntime-genai/package.nix
+++ b/pkgs/by-name/on/onnxruntime-genai/package.nix
@@ -191,7 +191,7 @@ effectiveStdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit cudaSupport cudaPackages onnxruntime; # for the python module
+    inherit cudaSupport cudaPackages onnxruntime onnxruntime-extensions; # for the python module
     protobuf = protobuf_21;
     tests = lib.optionalAttrs pythonSupport {
       python = python3Packages.onnxruntime-genai;
diff --git a/pkgs/development/python-modules/onnxruntime-genai/default.nix b/pkgs/development/python-modules/onnxruntime-genai/default.nix
index e971dc7909eb..6945e5d87951 100644
--- a/pkgs/development/python-modules/onnxruntime-genai/default.nix
+++ b/pkgs/development/python-modules/onnxruntime-genai/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage {
     re2
     onnxruntime-genai.protobuf
     onnxruntime-genai.onnxruntime
+    onnxruntime-genai.onnxruntime-extensions
   ] ++ lib.optionals onnxruntime-genai.passthru.cudaSupport (with onnxruntime-genai.passthru.cudaPackages; [
     libcublas # libcublasLt.so.XX libcublas.so.XX
     libcurand # libcurand.so.XX
