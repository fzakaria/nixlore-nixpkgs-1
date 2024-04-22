From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] rocmPackages: enable clr support for compressed device binaries
Date: Mon, 22 Apr 2024 06:14:06 +0000
Message-ID: <305920.patch.32c7ea8d5f9b@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920/commits/32c7ea8d5f9b0e87e6bd0c7f4d50979d042cb96f
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/clr/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 7d80242ccbda..b37357955567 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -121,6 +121,11 @@ in stdenv.mkDerivation (finalAttrs: {
       url = "https://salsa.debian.org/rocm-team/rocm-hipamd/-/raw/d6d20142c37e1dff820950b16ff8f0523241d935/debian/patches/0025-improve-rocclr-isa-compatibility-check.patch";
       hash = "sha256-8eowuRiOAdd9ucKv4Eg9FPU7c6367H3eP3fRAGfXc6Y=";
     })
+    (fetchpatch {
+      name = "clr-support-compressed-device-binaries.patch";
+      url = "https://github.com/GZGavinZhao/clr/commit/17e701c0f4217c8b7313d67e15f59a1854d22048.patch";
+      hash = "sha256-FPoLAXQjNlqwya6l5QIVQPgb1r6/HbB49xU5aDat3Ds=";
+    })
   ];
 
   postPatch = ''
@@ -135,10 +140,6 @@ in stdenv.mkDerivation (finalAttrs: {
     substituteInPlace hipamd/src/hip_embed_pch.sh \
       --replace "\''$LLVM_DIR/bin/clang" "${clang}/bin/clang"
 
-    # https://lists.debian.org/debian-ai/2024/02/msg00178.html
-    substituteInPlace rocclr/utils/flags.hpp \
-      --replace-fail "HIP_USE_RUNTIME_UNBUNDLER, false" "HIP_USE_RUNTIME_UNBUNDLER, true"
-
     substituteInPlace opencl/khronos/icd/loader/icd_platform.h \
       --replace-fail '#define ICD_VENDOR_PATH "/etc/OpenCL/vendors/";' \
                      '#define ICD_VENDOR_PATH "/run/opengl-driver/etc/OpenCL/vendors/";'
