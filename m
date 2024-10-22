From: "cdunder" <cdunder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] wprs: Fix missing runtime py dep.
Date: Tue, 22 Oct 2024 00:13:05 +0000
Message-ID: <350376.patch.8e51990db6ca@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/8e51990db6ca06f3fa1678c4927986414e4b1314
X-GitHub-Login: keatonhasse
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
