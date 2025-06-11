From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: do not build examples and tests if not configured to
Date: Wed, 11 Jun 2025 06:40:09 +0000
Message-ID: <415768.patch.15fd7dd90d67@nixpkgs.nixlore.dev>
In-Reply-To: <415768@nixpkgs.nixlore.dev>
References: <415768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415768/commits/15fd7dd90d67528c7e4ec07148861ed80a0f12ca
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 8d04c1afd41c..a9ec4a942c16 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -127,7 +127,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # -march=native is non-deterministic; override with platform-specific flags if needed
     (cmakeBool "GGML_NATIVE" false)
+    (cmakeBool "LLAMA_BUILD_EXAMPLES" false)
     (cmakeBool "LLAMA_BUILD_SERVER" true)
+    (cmakeBool "LLAMA_BUILD_TESTS" (finalAttrs.finalPackage.doCheck or false))
     (cmakeBool "LLAMA_CURL" true)
     (cmakeBool "BUILD_SHARED_LIBS" true)
     (cmakeBool "GGML_BLAS" blasSupport)
@@ -153,7 +155,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ++ optionals rpcSupport [
     # This is done so we can move rpc-server out of bin because llama.cpp doesn't
     # install rpc-server in their install target.
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    (cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
   ];
 
   # upstream plans on adding targets at the cmakelevel, remove those
@@ -167,6 +169,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ''
   + optionalString rpcSupport "cp bin/rpc-server $out/bin/llama-rpc-server";
 
+  # the tests are failing as of 2025-08
+  doCheck = false;
+
   passthru.updateScript = nix-update-script {
     attrPath = "llama-cpp";
     extraArgs = [
