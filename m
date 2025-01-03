From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-vet: fix compilation on darwin
Date: Fri, 03 Jan 2025 06:01:27 +0000
Message-ID: <370510.patch.abc3c53149b6@nixpkgs.nixlore.dev>
In-Reply-To: <370510@nixpkgs.nixlore.dev>
References: <370510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370510/commits/abc3c53149b6ae19bc6cd4cfb02344087275b21a
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-vet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
index 7f88be5ddfbf..78ffc45759f0 100644
--- a/pkgs/development/tools/rust/cargo-vet/default.nix
+++ b/pkgs/development/tools/rust/cargo-vet/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   stdenv,
   Security,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-M8sZzgSEMIB6pPVaE+tC18MCbwYaYpHOnhrEvm9JTso=";
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security zlib.dev ];
 
   # the test_project tests require internet access
   checkFlags = [
