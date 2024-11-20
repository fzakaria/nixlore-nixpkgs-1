From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-insta: 1.40.0 -> 1.41.1
Date: Wed, 20 Nov 2024 20:56:41 +0000
Message-ID: <357662.patch.dcbef78e8285@nixpkgs.nixlore.dev>
In-Reply-To: <357662@nixpkgs.nixlore.dev>
References: <357662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357662/commits/dcbef78e8285ad6704cb1262292ec271ea17ef04
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/by-name/ca/cargo-insta/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-insta/package.nix b/pkgs/by-name/ca/cargo-insta/package.nix
index a70f6b4e4585..84c834d0c59f 100644
--- a/pkgs/by-name/ca/cargo-insta/package.nix
+++ b/pkgs/by-name/ca/cargo-insta/package.nix
@@ -1,20 +1,21 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-insta";
-  version = "1.40";
+  version = "1.41.1";
 
   src = fetchFromGitHub {
     owner = "mitsuhiko";
     repo = "insta";
-    rev = "83f33653b687c84823fe6af00806107e1dd4f4b8";
-    hash = "sha256-eau5h75oZpxufTrf0fLHfr+3TIOFXB/kSgHX+o2GtiE=";
+    rev = version;
+    hash = "sha256-4u/BXHKkp7vlXFFlbZg+jon37jszPCtg7P00SfTkBIQ=";
   };
 
-  cargoHash = "sha256-OqM8SERSWHtbvW6SZfM7lOrQZu66uzsv5wiD3Iqaf3s=";
+  cargoHash = "sha256-Nr+7XmqWt3qAhb8HxKg8qGlS5ZX3uR5FEr/pf7qNiBY=";
 
   checkFlags = [
   # Depends on `rustfmt` and does not matter for packaging.
@@ -23,6 +24,10 @@ rustPlatform.buildRustPackage rec {
   "--skip=test_force_update_snapshots"
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Cargo subcommand for snapshot testing";
     mainProgram = "cargo-insta";
