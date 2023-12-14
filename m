From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyprland-autoname-workspaces: add passthru.updateScript
Date: Thu, 14 Dec 2023 02:23:30 +0000
Message-ID: <274122.patch.5691f8b0814f@nixpkgs.nixlore.dev>
In-Reply-To: <274122@nixpkgs.nixlore.dev>
References: <274122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274122/commits/5691f8b0814fbcc9240de5339d93493c21c322ad
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
index 6e8703c1ea5e..a2f3c8b84e95 100644
--- a/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
+++ b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -16,6 +17,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ImQIewPFsKZ+9Q5KoV9DL9K1ZWRR1cd6I81Ri/fAqak=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Automatically rename workspaces with icons of started applications";
     homepage = "https://github.com/hyprland-community/hyprland-autoname-workspaces";
