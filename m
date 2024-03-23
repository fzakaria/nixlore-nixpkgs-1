From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/62] Revert "cargo-modules: 0.11.2 -> 0.15.5"
Date: Sat, 23 Mar 2024 08:53:30 +0000
Message-ID: <298312.patch.a446bd881c37@nixpkgs.nixlore.dev>
In-Reply-To: <298312@nixpkgs.nixlore.dev>
References: <298312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298312/commits/a446bd881c37430dfab0b0c8b0b73325ac23ffc1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ce53412a5f034be909e65a59989cf880a3338708.
---
 .../tools/rust/cargo-modules/default.nix      | 31 +++----------------
 1 file changed, 4 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-modules/default.nix b/pkgs/development/tools/rust/cargo-modules/default.nix
index 48ea87895a18..122bbe2a0e90 100644
--- a/pkgs/development/tools/rust/cargo-modules/default.nix
+++ b/pkgs/development/tools/rust/cargo-modules/default.nix
@@ -2,44 +2,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-modules";
-  version = "0.15.5";
+  version = "0.11.2";
 
   src = fetchFromGitHub {
     owner = "regexident";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-+jHanZ2/BIgNLUpMlibfUAVfA6QTPlavRci2YD1w3zE=";
+    rev = version;
+    hash = "sha256-dfeY9YylHF1QHNv7yTNYxUBxzcb276H80WL6JgXR/KY=";
   };
 
-  cargoHash = "sha256-umaKVs1fFiUKz2HIJuB+7skSwRQbG12dl9eD+et42go=";
+  cargoHash = "sha256-elzLO2YNDsD9FjCW0+2pUWgcJzOvzK+lyZBxrjVXoA8=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices
   ];
 
-  checkFlags = [
-    "--skip=cfg_test::smoke"
-    "--skip=colors::ansi::smoke"
-    "--skip=colors::plain::smoke"
-    "--skip=colors::truecolor::smoke"
-    "--skip=focus_on::glob_path::smoke"
-    "--skip=focus_on::self_path::smoke"
-    "--skip=focus_on::simple_path::smoke"
-    "--skip=focus_on::use_tree::smoke"
-    "--skip=functions::function_body"
-    "--skip=functions::function_inputs"
-    "--skip=functions::function_outputs"
-    "--skip=max_depth::depth_2::smoke"
-    "--skip=selection::no_fns::smoke"
-    "--skip=selection::no_modules::smoke"
-    "--skip=selection::no_traits::smoke"
-    "--skip=selection::no_types::smoke"
-    "--skip=fields::enum_fields"
-    "--skip=fields::struct_fields"
-    "--skip=fields::tuple_fields"
-    "--skip=fields::union_fields"
-  ];
-
   meta = with lib; {
     description = "A cargo plugin for showing a tree-like overview of a crate's modules";
     homepage = "https://github.com/regexident/cargo-modules";
