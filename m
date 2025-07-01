From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] espflash: remove udev dependency
Date: Tue, 01 Jul 2025 19:48:40 +0000
Message-ID: <421600.patch.4f87aff30666@nixpkgs.nixlore.dev>
In-Reply-To: <421600@nixpkgs.nixlore.dev>
References: <421600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421600/commits/4f87aff30666f7697190fd9febf813737a7f3722
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed in https://github.com/esp-rs/espflash/commit/a105cb01b4ca649d9e8adbd790007637a9677172
---
 pkgs/by-name/es/espflash/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/es/espflash/package.nix b/pkgs/by-name/es/espflash/package.nix
index 1b0231aed23f..da354bbf4746 100644
--- a/pkgs/by-name/es/espflash/package.nix
+++ b/pkgs/by-name/es/espflash/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pkg-config,
   installShellFiles,
-  udev,
   stdenv,
   nix-update-script,
   openssl,
@@ -29,11 +28,7 @@ rustPlatform.buildRustPackage rec {
   # Needed to get openssl-sys to use pkg-config.
   OPENSSL_NO_VENDOR = 1;
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      udev
-    ];
+  buildInputs = [ openssl ];
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-O/rZU0fflF0Sa44mO2dUFOeW7uQdNzzGaMeyaYHaFiI=";
