From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whisper-cpp: rocmSupport
Date: Tue, 06 Feb 2024 10:39:53 +0000
Message-ID: <286723.patch.d0beae8d9950@nixpkgs.nixlore.dev>
In-Reply-To: <286723@nixpkgs.nixlore.dev>
References: <286723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286723/commits/d0beae8d9950dafb417fb6a12fcf516032c9e01d
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/openai-whisper-cpp/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index e2fd352422a8..494daf25e6e5 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -13,6 +13,9 @@
 , config
 , cudaSupport ? config.cudaSupport
 , cudaPackages ? {}
+
+, rocmSupport ? config.rocmSupport
+, rocmPackages ? {}
 }:
 
 let
@@ -66,6 +69,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       libcublas.dev
       libcublas.lib
       libcublas.static
+    ]) ++ lib.optionals rocmSupport (with rocmPackages; [
+      clr
+      hipblas
+      rocblas
     ]);
 
   postPatch = let
@@ -81,6 +88,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     WHISPER_COREML_ALLOW_FALLBACK = "1";
   } // lib.optionalAttrs cudaSupport {
     WHISPER_CUBLAS = "1";
+  } // lib.optionalAttrs rocmSupport {
+    WHISPER_HIPBLAS = "1";
+    ROCM_PATH = rocmPackages.clr;
+    GPU_TARGETS = lib.concatStringsSep "," rocmPackages.clr.gpuTargets;
   };
 
   makeFlags = [ "main" "stream" "command" ];
