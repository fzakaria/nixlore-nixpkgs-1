From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-deadlinks: fix build
Date: Tue, 05 Nov 2024 03:51:11 +0000
Message-ID: <353755.patch.5955b4feac7f@nixpkgs.nixlore.dev>
In-Reply-To: <353755@nixpkgs.nixlore.dev>
References: <353755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353755/commits/5955b4feac7f20d4a271a44c05b244d026d5818c
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-deadlinks/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-deadlinks/default.nix b/pkgs/development/tools/rust/cargo-deadlinks/default.nix
index 70c9a377f00c..b5e73fd9e0df 100644
--- a/pkgs/development/tools/rust/cargo-deadlinks/default.nix
+++ b/pkgs/development/tools/rust/cargo-deadlinks/default.nix
@@ -16,6 +16,9 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # uses internet
     "--skip non_existent_http_link --skip working_http_check"
+    # makes assumption about HTML paths that changed in rust 1.82.0
+    "--skip simple_project::it_checks_okay_project_correctly"
+    "--skip cli_args::it_passes_arguments_through_to_cargo"
   ] ++ lib.optional (stdenv.hostPlatform.system != "x86_64-linux")
     # assumes the target is x86_64-unknown-linux-gnu
     "--skip simple_project::it_checks_okay_project_correctly";
