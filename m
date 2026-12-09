From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rocmPackages.rccl: fix MSCCL kernel generation
Date: Wed, 09 Dec 2026 22:43:23 +0000
Message-ID: <600067.patch.9d1478d76cb0@nixpkgs.nixlore.dev>
In-Reply-To: <600067@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067/commits/9d1478d76cb064f1b2ea75f3df366efaf7e6ec2c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209224323.KbQ3YPysRaioAj6cf0ikVy3nLv6PUmRN_JArt8r-e4A@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/7/rccl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix
index 8ea4828016b5..f1facceb0a6b 100644
--- a/pkgs/development/rocm-modules/7/rccl/default.nix
+++ b/pkgs/development/rocm-modules/7/rccl/default.nix
@@ -104,7 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ROCM_PATCH_VERSION" rocm-core.ROCM_LIBPATCH_VERSION)
     (lib.cmakeFeature "ROCM_VERSION" rocm-core.ROCM_LIBPATCH_VERSION)
     (lib.cmakeBool "BUILD_BFD" false) # Can't get it to detect bfd.h
-    (lib.cmakeBool "ENABLE_MSCCL_KERNEL" true)
+    # Not cmakeBool: src/device/generate.py only generates the MSCCL kernels for the literal "ON"
+    (lib.cmakeFeature "ENABLE_MSCCL_KERNEL" "ON")
 
     # Only built for gfx942/gfx950 (dropped with a warning otherwise), opt-in at runtime with RCCL_MSCCLPP_ENABLE=1
     (lib.cmakeBool "ENABLE_MSCCLPP" true)
