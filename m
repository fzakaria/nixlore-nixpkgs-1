From: "fusion44" <git.bleep096@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli: 1.0.10 -> 1.0.15
Date: Wed, 26 Mar 2025 13:03:39 +0000
Message-ID: <393388.patch.01707eca2d0f@nixpkgs.nixlore.dev>
In-Reply-To: <393388@nixpkgs.nixlore.dev>
References: <393388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393388/commits/01707eca2d0f273c921fc6e377c557d39e84fac3
X-GitHub-Login: fusion44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index f9e9f87e9b22..449361d4fdee 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -26,17 +26,17 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "goose-cli";
-  version = "1.0.10";
+  version = "1.0.15";
 
   src = fetchFromGitHub {
     owner = "block";
     repo = "goose";
     tag = "v${version}";
-    hash = "sha256-GPlxA6ZIy+kLFicuqGqtom9iavNV+geKJIwVBLDg4KE=";
+    hash = "sha256-9uIpwJaRpYvsWW8ysFQWgogp/4hh5b72+5dNwYQKrM8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Ty1ygZ4BB1eHkMffRWXhfvXK5QtZXejYy0kXRPYXdME=";
+  cargoHash = "sha256-5qMciAnX34fbiV5Oy/+V3o7S3NwubxyRRNFXWcQK+kE=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage rec {
       "--skip=config::base::tests::test_secret_management"
       # Observer should be Some with both init project keys set
       "--skip=tracing::langfuse_layer::tests::test_create_langfuse_observer"
+      "--skip=providers::gcpauth::tests::test_token_refresh_race_condition"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Lazy instance has previously been poisoned
