From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] linux: verify basic configuration sanity
Date: Mon, 17 Mar 2025 10:34:50 +0000
Message-ID: <390631.patch.afa9262cb5e3@nixpkgs.nixlore.dev>
In-Reply-To: <390631@nixpkgs.nixlore.dev>
References: <390631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390631/commits/afa9262cb5e37a376b5ebdae06f9ea8e24b890f4
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a couple of cases where we used the wrong compiler, let's
detect them early.
---
 pkgs/os-specific/linux/kernel/generic.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 334e76efb60a..b63982372c21 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -182,10 +182,34 @@ let
         KERNEL_CONFIG="$buildRoot/kernel-config" AUTO_MODULES=$autoModules \
         PREFER_BUILTIN=$preferBuiltin BUILD_ROOT="$buildRoot" SRC=. MAKE_FLAGS="$makeFlags" \
         perl -w $generateConfig
+
+
     '';
 
     installPhase = "mv $buildRoot/.config $out";
 
+    doCheck = true;
+
+    # Because gcc and binutils are still pulled in via buildPackages
+    # even in pkgsLLVM, we have to be extra careful that they doesn't
+    # leak into the build.
+    checkPhase = lib.optionalString stdenv.cc.isClang ''
+      if ! grep -Fq CONFIG_CC_IS_CLANG=y $buildRoot/.config; then
+        echo "Kernel config didn't recognize the clang compiler?"
+        exit 1
+      fi
+    '' + lib.optionalString stdenv.cc.bintools.isLLVM ''
+      if ! grep -Fq CONFIG_LD_IS_LLD=y $buildRoot/.config; then
+        echo "Kernel config didn't recognize the LLVM linker?"
+        exit 1
+      fi
+    '' + lib.optionalString withRust ''
+      if ! grep -Fq CONFIG_RUST_IS_AVAILABLE=y $buildRoot/.config; then
+        echo "Kernel config didn't find Rust toolchain?"
+        exit 1
+      fi
+    '';
+
     enableParallelBuilding = true;
 
     passthru = rec {
