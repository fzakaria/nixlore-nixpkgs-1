From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Linux Kernel Toolchain Selection Fixes
Date: Sat, 26 Apr 2025 07:24:30 +0000
Message-ID: <390631.c2831927650@nixpkgs.nixlore.dev>
In-Reply-To: <390631@nixpkgs.nixlore.dev>
References: <390631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390631#issuecomment-2831927650
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work:

(reverted `linux: disable Rust support by default for clang` commit)

```diff
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index c10d5f6b13b2..3473a3ead8c0 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -245,6 +245,8 @@ lib.makeOverridable (
 
         RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
 
+        BINDGEN_EXTRA_CLANG_ARGS = "-Qunused-arguments";
+
         # avoid leaking Rust source file names into the final binary, which adds
         # a false dependency on rust-lib-src on targets with uncompressed kernels
         KRUSTFLAGS = lib.optionalString withRust "--remap-path-prefix ${rustPlatform.rustLibSrc}=/";

```
