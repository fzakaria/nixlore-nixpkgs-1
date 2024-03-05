From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] [23.11] ollama: make necessary fixes for backport
Date: Tue, 05 Mar 2024 04:05:39 +0000
Message-ID: <293404.patch.bef5539be066@nixpkgs.nixlore.dev>
In-Reply-To: <293404@nixpkgs.nixlore.dev>
References: <293404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293404/commits/bef5539be0661ab73d9f084fdf8db03d92be5634
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace gcc12 with gcc11, since the older nvcc requires an older gcc.

Change `--replace-fail` flag to `--replace`, since thats what stable substituteInPlace supports.

Add symlinks in `${cudatoolkit}/lib` to the `libcuda.so` stub.
---
 pkgs/tools/misc/ollama/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index 7a0fea0c116b..3ad33f651f66 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -10,7 +10,7 @@
 
 , pkgs
 , cmake
-, gcc12
+, gcc11
 , clblast
 , libdrm
 , rocmPackages
@@ -59,6 +59,13 @@ let
       cudaPackages.cudatoolkit
       cudaPackages.cuda_cudart
     ];
+    postBuild = ''
+      rm "$out/lib64"
+      ln -s "lib" "$out/lib64"
+
+      ln -s "stubs/libcuda.so" "$out/lib/libcuda.so"
+      ln -s "stubs/libcuda.so" "$out/lib/libcuda.so.1"
+    '';
   };
 
   runtimeLibs = lib.optionals enableRocm [
@@ -78,7 +85,7 @@ let
 
   goBuild =
     if enableCuda then
-      buildGoModule.override { stdenv = overrideCC stdenv gcc12; }
+      buildGoModule.override { stdenv = overrideCC stdenv gcc11; }
     else
       buildGoModule;
   preparePatch = patch: hash: fetchpatch {
@@ -137,9 +144,9 @@ goBuild ((lib.optionalAttrs enableRocm {
       --subst-var-by cmakeIncludePatch '${./cmake-include.patch}'
     # `ollama/llm/generate/gen_common.sh` -> "avoid duplicate main symbols when we link into the cgo binary"
     substituteInPlace llm/llama.cpp/examples/server/server.cpp \
-      --replace-fail 'int main(' 'int __main('
+      --replace 'int main(' 'int __main('
     # replace inaccurate version number with actual release version
-    substituteInPlace version/version.go --replace-fail 0.0.0 '${version}'
+    substituteInPlace version/version.go --replace 0.0.0 '${version}'
   '';
   preBuild = ''
     export OLLAMA_SKIP_PATCHING=true
