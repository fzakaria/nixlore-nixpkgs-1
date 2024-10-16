From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-plz: add changelog to meta
Date: Wed, 16 Oct 2024 15:17:23 +0000
Message-ID: <349062.patch.41c74c8bc219@nixpkgs.nixlore.dev>
In-Reply-To: <349062@nixpkgs.nixlore.dev>
References: <349062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349062/commits/41c74c8bc21988f81dbaa2127d63867e379372bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/release-plz/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/release-plz/package.nix b/pkgs/by-name/re/release-plz/package.nix
index 8511ac9c4cc9..87e43d32bb1c 100644
--- a/pkgs/by-name/re/release-plz/package.nix
+++ b/pkgs/by-name/re/release-plz/package.nix
@@ -7,6 +7,7 @@
 , perl
 , openssl
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "release-plz";
   version = "0.3.98";
@@ -21,6 +22,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-66P9ShtMZM5XcH8Q9ifw92VCDcwKPhZOywj3Acbhf9o=";
 
   nativeBuildInputs = [ installShellFiles pkg-config perl ];
+
   buildInputs = [ openssl ];
 
   buildAndTestSubdir = "crates/release_plz";
@@ -38,6 +40,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Publish Rust crates from CI with a Release PR";
     homepage = "https://release-plz.ieni.dev";
+    changelog = "https://github.com/MarcoIeni/release-plz/blob/release-plz-v${version}/CHANGELOG.md";
     license = with lib.licenses; [ asl20 mit ];
     maintainers = with lib.maintainers; [ dannixon ];
     mainProgram = "release-plz";
