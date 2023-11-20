From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llama-cpp: build shared libs & provide models
Date: Mon, 20 Nov 2023 13:12:55 +0000
Message-ID: <268712.patch.c9117af41e84@nixpkgs.nixlore.dev>
In-Reply-To: <268712@nixpkgs.nixlore.dev>
References: <268712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268712/commits/c9117af41e84009b50ebf4c85c4c467c7dd379ee
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 7328416b93dc..f2c74a89f8e7 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DLLAMA_NATIVE=OFF"
     "-DLLAMA_BUILD_SERVER=ON"
+    "-DBUILD_SHARED_LIBS=ON"
   ]
   ++ lib.optionals metalSupport [
     "-DCMAKE_C_FLAGS=-D__ARM_FEATURE_DOTPROD=1"
@@ -113,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
+    mkdir -p $out/{bin,lib,share/models}
 
     for f in bin/*; do
       test -x "$f" || continue
@@ -122,6 +123,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${lib.optionalString metalSupport "cp ./bin/ggml-metal.metal $out/bin/ggml-metal.metal"}
 
+    cp libggml_shared${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libggml_shared${stdenv.hostPlatform.extensions.sharedLibrary}
+    cp libllama${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libllama${stdenv.hostPlatform.extensions.sharedLibrary}
+
+    cp $src/models/* $out/share/models
+
     runHook postInstall
   '';
 
