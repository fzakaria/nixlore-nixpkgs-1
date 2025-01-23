From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] chromium: unbreak build on aarch64-linux
Date: Thu, 23 Jan 2025 11:41:14 +0000
Message-ID: <376083.patch.1a0f903eeac0@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/1a0f903eeac0058f4b4843967f1b1a6f281dc7d1
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hotfixes the following error happening only on aarch64-linux:

~~~
FAILED: v8_context_snapshot_generator

ld.lld: error: undefined symbol: __arm_tpidr2_save
>>> referenced by rotate_sme.cc
>>>               obj/third_party/libyuv/v8_context_snapshot_generator.lto.libyuv_sme.a(rotate_sme.o at 94).o:(TransposeWxH_SME)
>>> referenced by rotate_sme.cc
>>>               obj/third_party/libyuv/v8_context_snapshot_generator.lto.libyuv_sme.a(rotate_sme.o at 94).o:(TransposeUVWxH_SME)
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
~~~

It's unclear to me what underlying change is causing this, but given
this is a channel blocker, a hotfix should be good enough for now and
buys us enough time to fix this properly.

Note that libyuv SME is only a thing on aarch64-linux and was recently
also recently temporarily disabled by upstream due to LLVM regressions.
---
 pkgs/applications/networking/browsers/chromium/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e231afbe7859..b6206784c9ce 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -750,6 +750,10 @@ let
         # Use nixpkgs Rust compiler instead of the one shipped by Chromium.
         rust_sysroot_absolute = "${buildPackages.rustc}";
       }
+      // lib.optionalAttrs (chromiumVersionAtLeast "132" && stdenv.hostPlatform.isAarch64) {
+        # Hotfix for "ld.lld: error: undefined symbol: __arm_tpidr2_save" on aarch64-linux
+        libyuv_use_sme = false;
+      }
       // lib.optionalAttrs (chromiumVersionAtLeast "127") {
         rust_bindgen_root = "${buildPackages.rust-bindgen}";
       }
