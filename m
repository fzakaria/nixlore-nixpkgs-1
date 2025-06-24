From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rustPlatform.rustVendorSrc: init
Date: Tue, 24 Jun 2025 17:27:55 +0000
Message-ID: <419632.patch.453d6b714ecb@nixpkgs.nixlore.dev>
In-Reply-To: <419632@nixpkgs.nixlore.dev>
References: <419632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419632/commits/453d6b714ecbb28a38bc5c26d85b60ae52eb0227
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed when compiling against rustLibSrc, for example when using
wasm-pack. The upstream Cargo.lock may not include those dependencies.
---
 pkgs/development/compilers/rust/make-rust-platform.nix | 6 ++++++
 pkgs/development/compilers/rust/rust-vendor-src.nix    | 6 ++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/compilers/rust/rust-vendor-src.nix

diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 29a7e5f95194..1f69bb92e213 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -51,6 +51,12 @@
         inherit runCommand rustc;
       };
 
+      # Useful when rebuilding std
+      # e.g. when building wasm with wasm-pack
+      rustVendorSrc = callPackage ./rust-vendor-src.nix {
+        inherit runCommand rustc;
+      };
+
       # Hooks
       inherit
         (callPackages ../../../build-support/rust/hooks {
diff --git a/pkgs/development/compilers/rust/rust-vendor-src.nix b/pkgs/development/compilers/rust/rust-vendor-src.nix
new file mode 100644
index 000000000000..18d9922e1c6c
--- /dev/null
+++ b/pkgs/development/compilers/rust/rust-vendor-src.nix
@@ -0,0 +1,6 @@
+{ runCommand, rustc }:
+
+runCommand "rust-vendor-src" { } ''
+  tar --strip-components=1 -xzf ${rustc.src}
+  mv vendor $out
+''
