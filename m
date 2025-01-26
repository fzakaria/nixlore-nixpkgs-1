From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-asm: remove
Date: Sun, 26 Jan 2025 19:21:38 +0000
Message-ID: <377077.patch.27f3d0294793@nixpkgs.nixlore.dev>
In-Reply-To: <377077@nixpkgs.nixlore.dev>
References: <377077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377077/commits/27f3d02947937de02ca794d3f5257401ea4c5cb9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6 years since the last upstream commit.  Lockfile is too old for
fetchCargoVendor.
---
 .../tools/rust/cargo-asm/default.nix          | 34 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/cargo-asm/default.nix

diff --git a/pkgs/development/tools/rust/cargo-asm/default.nix b/pkgs/development/tools/rust/cargo-asm/default.nix
deleted file mode 100644
index f8cd24e153d3..000000000000
--- a/pkgs/development/tools/rust/cargo-asm/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  Security,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-asm";
-  version = "2019-12-24";
-
-  src = fetchFromGitHub {
-    owner = "gnzlbg";
-    repo = "cargo-asm";
-    rev = "577f890ebd4a09c8265710261e976fe7bfce8668";
-    sha256 = "1f6kzsmxgdms9lq5z9ynnmxymk9k2lzlp3caa52wqjvdw1grw0rb";
-  };
-
-  cargoHash = "sha256-QsaOFman+VBSIAbCalW63I3QXY0uECZy9+ufOKhSQrA=";
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  # Test checks against machine code output, which fails with some
-  # LLVM/compiler versions.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Display the assembly or LLVM-IR generated for Rust source code";
-    homepage = "https://github.com/gnzlbg/cargo-asm";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthiasbeyer ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a0db6ec6d3fb..3a7a97297944 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -196,6 +196,7 @@ mapAliases {
   calculix = calculix-ccx; # Added 2024-12-18
   calligra = kdePackages.calligra; # Added 2024-09-27
   callPackage_i686 = pkgsi686Linux.callPackage;
+  cargo-asm = throw "'cargo-asm' has been removed due to lack of upstream maintenance. Consider 'cargo-show-asm' as an alternative.";
   cask = emacs.pkgs.cask; # Added 2022-11-12
   canonicalize-jars-hook = stripJavaArchivesHook; # Added 2024-03-17
   cargo-deps = throw "cargo-deps has been removed as the repository is deleted"; # Added 2024-04-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4c00c5bcb56..883a1edf6927 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6679,9 +6679,6 @@ with pkgs;
   cargo-tarpaulin = callPackage ../development/tools/analysis/cargo-tarpaulin {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  cargo-asm = callPackage ../development/tools/rust/cargo-asm {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
   cargo-bazel = callPackage ../development/tools/rust/cargo-bazel {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
