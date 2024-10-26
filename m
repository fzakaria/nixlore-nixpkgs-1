From: "cdunder" <cdunder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] wprs: Fix missing runtime py dep.
Date: Sat, 26 Oct 2024 00:16:23 +0000
Message-ID: <351309.patch.3e7fda332b34@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309/commits/3e7fda332b342280140961bb9c01d013b94766bb
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wprs command requires psutils but is not built to have it.
---
 pkgs/by-name/wp/wprs/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
index 9adb934731d1..6924a0f25a59 100644
--- a/pkgs/by-name/wp/wprs/package.nix
+++ b/pkgs/by-name/wp/wprs/package.nix
@@ -5,9 +5,8 @@
   pkg-config,
   libxkbcommon,
   python3,
-  python3Packages,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "wprs";
   version = "0-unstable-2024-10-22";
 
@@ -24,9 +23,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libxkbcommon
-    python3
-    python3Packages.psutil
-
+    (python3.withPackages (pp: with pp; [ psutil ]))
   ];
 
   cargoLock = {
