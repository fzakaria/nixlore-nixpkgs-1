From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-expand: use fetchCargoVendor
Date: Fri, 17 Jan 2025 10:45:22 +0000
Message-ID: <374508.patch.4b6b497b4dd8@nixpkgs.nixlore.dev>
In-Reply-To: <374508@nixpkgs.nixlore.dev>
References: <374508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374508/commits/4b6b497b4dd8a161986970279a589d102e6b6e2c
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-expand` is currently broken on macOS due to https://github.com/rust-lang/cargo/issues/13662.
It's now using bat 0.25, which has a directory
src/syntax_mapping/builtins/macos that's only kept around by a
`.gitkeep` file, and when that's left out it causes the build to fail
while attempting to open the directory.

`fetchCargoVendor` doesn't have that bug, so using it instead of the
default fetcher works around the problem.
---
 pkgs/by-name/ca/cargo-expand/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-expand/package.nix b/pkgs/by-name/ca/cargo-expand/package.nix
index 22368dfa43e2..883f152ee86f 100644
--- a/pkgs/by-name/ca/cargo-expand/package.nix
+++ b/pkgs/by-name/ca/cargo-expand/package.nix
@@ -15,7 +15,8 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-nbzQmZ8hAiU8K+/VHwbEniTsioCgQhbADIxV9tL3M1k=";
   };
 
-  cargoHash = "sha256-sOxLRNGIHsUBNWWRUo2qyeewL06rU5paq4LbXpksMzg=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-aLHeGAIVm6hY+sRymQjQf2WwiwkIDKl+GSvI/D6JOCo=";
 
   meta = with lib; {
     description = "Cargo subcommand to show result of macro expansion";
