From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linux: disable Rust support by default for clang
Date: Mon, 17 Mar 2025 10:34:53 +0000
Message-ID: <390631.patch.4748ced4ec9c@nixpkgs.nixlore.dev>
In-Reply-To: <390631@nixpkgs.nixlore.dev>
References: <390631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390631/commits/4748ced4ec9ced8ab4df05a4aa7908084b08ef27
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo is currently broken for cross-compilation setups like pkgsLLVM.
There is also some sadness with the bindgen wrapper that isn't solved
yet:

>   BINDGEN rust/bindings/bindings_generated.rs
> Unable to generate bindings: clang diagnosed error: error: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
>
> make[3]: *** [../rust/Makefile:311: rust/bindings/bindings_generated.rs] Error 1
> make[3]: *** Deleting file 'rust/bindings/bindings_generated.rs'
> make[2]: *** [/build/linux-6.13.7/Makefile:1274: prepare] Error 2
> make[1]: *** [/build/linux-6.13.7/Makefile:251: __sub-make] Error 2
> make[1]: Leaving directory '/build/linux-6.13.7/build'
> make: *** [Makefile:251: __sub-make] Error 2

Opt-out of Rust support for now to be able to build the Linux kernel
with clang at all.
---
 pkgs/development/compilers/rust/cargo.nix | 4 ++++
 pkgs/os-specific/linux/kernel/generic.nix | 7 ++++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 4461d87f0853..ab3230f81d91 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -75,6 +75,10 @@ rustPlatform.buildRustPackage.override {
     license = [ licenses.mit licenses.asl20 ];
     platforms = platforms.unix;
     # https://github.com/alexcrichton/nghttp2-rs/issues/2
+    #
+    # If you fix this, please also re-enable Rust in the Linux kernel
+    # or ping @blitz. Look for cargo here:
+    # pkgs/os-specific/linux/kernel/generic.nix
     broken = stdenv.hostPlatform.isx86 && stdenv.buildPlatform != stdenv.hostPlatform;
   };
 }
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index cd879958316b..5e894570c98a 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -109,7 +109,12 @@ let
 
   commonStructuredConfig = import ./common-config.nix {
     inherit lib stdenv version;
-    rustAvailable = lib.meta.availableOn stdenv.hostPlatform rustc;
+    rustAvailable = lib.meta.availableOn stdenv.hostPlatform rustc
+      # Cargo is broken for cross-compilation. See here for context:
+      # pkgs/development/compilers/rust/cargo.nix
+      && !(stdenv.hostPlatform.isx86 && stdenv.buildPlatform != stdenv.hostPlatform)
+      # Bindgen and clang don't get along right now.
+      && !stdenv.cc.isClang;
 
     features = kernelFeatures; # Ensure we know of all extra patches, etc.
   };
