From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bpf-linker: add option to use Rust LLVM instead of system LLVM
Date: Fri, 01 Mar 2024 12:33:07 +0000
Message-ID: <292566.patch.f8a9fd428692@nixpkgs.nixlore.dev>
In-Reply-To: <292566@nixpkgs.nixlore.dev>
References: <292566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292566/commits/f8a9fd42869208c459312826c24c8cb024ae9d2f
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/bpf-linker/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/bpf-linker/default.nix b/pkgs/development/tools/bpf-linker/default.nix
index 1d95bb9c8cf7..f5fd6c3a456b 100644
--- a/pkgs/development/tools/bpf-linker/default.nix
+++ b/pkgs/development/tools/bpf-linker/default.nix
@@ -6,6 +6,7 @@
 , zlib
 , ncurses
 , libxml2
+, useRustLlvm ? false
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,11 +22,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-jLbQ49fxLROEAgokbVAy8yDIRe/MhFJxutRzSEtlnEk=";
 
-  buildNoDefaultFeatures = true;
+  buildNoDefaultFeatures = !useRustLlvm;
 
-  nativeBuildInputs = [ llvmPackages_16.llvm ];
+  nativeBuildInputs = lib.optional (!useRustLlvm) llvmPackages_16.llvm;
   buildInputs = [ zlib ncurses libxml2 ];
 
+  # aya-rustc-llvm-proxy will run cargo-metadata from $cargoDeps, so we need to fixup the .cargo/config there.
+  postPatch = lib.optionalString useRustLlvm ''
+    substituteInPlace $cargoDepsCopy/.cargo/config --replace @vendor@ $cargoDepsCopy
+  '';
+
   # fails with: couldn't find crate `core` with expected target triple bpfel-unknown-none
   # rust-src and `-Z build-std=core` are required to properly run the tests
   doCheck = false;
