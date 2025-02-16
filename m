From: "Adminy" <22717869+adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] surrealdb: 2.0.2 -> 2.2.0
Date: Sun, 16 Feb 2025 08:39:18 +0000
Message-ID: <382512.patch.cd3f5d280967@nixpkgs.nixlore.dev>
In-Reply-To: <382512@nixpkgs.nixlore.dev>
References: <382512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382512/commits/cd3f5d28096754cb91c79c94fb67b82d7760f414
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version Bump
---
 pkgs/by-name/su/surrealdb/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 83416ddc8aac..8f7022301761 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -5,29 +5,23 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
-  rocksdb_8_3,
+  rocksdb,
   testers,
   surrealdb,
   darwin,
   protobuf,
-}:
-
-let
-  rocksdb = rocksdb_8_3;
-in
-rustPlatform.buildRustPackage rec {
+}: rustPlatform.buildRustPackage rec {
   pname = "surrealdb";
-  version = "2.0.2";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "surrealdb";
     repo = "surrealdb";
     rev = "v${version}";
-    hash = "sha256-kTTZx/IXXJrkC0qm4Nx0hYPbricNjwFshCq0aFYCTo0=";
+    hash = "sha256-gsIeoxSfbHHSdpPn6xAB/t5w3cLtpu6MjTuf5xsI6wI=";
   };
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-yJfpxklHD/qbEoUS4OMAzlc9/0d/iW3EABU6AK/Maqo=";
+  cargoHash = "sha256-OXcQsDCiT3seMQhyKEKfC8pcd4MXwbql5+ZDGGkhPMI=";
 
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
@@ -54,8 +48,6 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   checkFlags = [
-    # flaky
-    "--skip=ws_integration::none::merge"
     # requires docker
     "--skip=database_upgrade"
   ];
