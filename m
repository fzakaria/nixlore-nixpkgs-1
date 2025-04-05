From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] turned to cargo hash
Date: Sat, 05 Apr 2025 08:47:04 +0000
Message-ID: <396259.patch.e9e0ae85fe30@nixpkgs.nixlore.dev>
In-Reply-To: <396259@nixpkgs.nixlore.dev>
References: <396259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396259/commits/e9e0ae85fe30e68026665ed0de3dbca902cb59ae
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevy_skein/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
index 222663b970a0..0ceffb6ab8a0 100644
--- a/pkgs/by-name/be/bevy_skein/package.nix
+++ b/pkgs/by-name/be/bevy_skein/package.nix
@@ -12,6 +12,7 @@
 rustPlatform.buildRustPackage rec {
   pname = "bevy_skein";
   version = "0.2.0-rc.1";
+
   src = fetchFromGitHub {
     owner = "rust-adventure";
     repo = "skein";
@@ -19,12 +20,8 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-OjOb+bAWApHIjt4EsfM/fscB7T5chArRuUGb5RbYuTk=";
   };
 
-  cargoLock = {
-    lockFile = "${src}/Cargo.lock";
-    outputHashes = {
-      # You'll need to add output hashes for any git dependencies here
-    };
-  };
+  # Use cargoHash instead of cargoSha256 (which is deprecated in newer Nixpkgs)
+  cargoHash = "sha256-75VKMeIv9tnNMVBNrOTRJBBoXP6kabTBqIv2oUdiDUo=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs =
@@ -32,7 +29,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optionals stdenv.isLinux [
       alsa-lib
       udev
-    ] # Add ALSA for Linux
+    ]
     ++ lib.optionals stdenv.isDarwin [
       darwin.apple_sdk.frameworks.Security
       darwin.apple_sdk.frameworks.SystemConfiguration
