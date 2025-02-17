From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove temporary updater code.
Date: Mon, 17 Feb 2025 17:19:38 +0000
Message-ID: <382874.patch.96affbbfdf68@nixpkgs.nixlore.dev>
In-Reply-To: <382874@nixpkgs.nixlore.dev>
References: <382874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382874/commits/96affbbfdf681c866d7810228a1da9753e860f72
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asusctl/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index 8df87263130f..6755cc9b6dc5 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -14,7 +14,6 @@
   seatd,
   wayland,
   glibc,
-  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "asusctl";
@@ -94,8 +93,6 @@ rustPlatform.buildRustPackage rec {
       --add-needed ${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = with lib; {
     description = "Control daemon, CLI tools, and a collection of crates for interacting with ASUS ROG laptops";
     homepage = "https://gitlab.com/asus-linux/asusctl";
