From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gruvbox-plus-icons: add nix-update-script
Date: Sat, 11 Jan 2025 13:06:44 +0000
Message-ID: <372925.patch.39393d56843e@nixpkgs.nixlore.dev>
In-Reply-To: <372925@nixpkgs.nixlore.dev>
References: <372925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372925/commits/39393d56843e1082ba74152d99edf46609c2e84e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gruvbox-plus-icons/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
index fd64d17f4327..1716e3e9fdec 100644
--- a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
+++ b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
@@ -6,6 +6,7 @@
   plasma5Packages,
   gnome-icon-theme,
   hicolor-icon-theme,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -41,6 +42,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontBuild = true;
   dontConfigure = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Icon pack for Linux desktops based on the Gruvbox color scheme";
     homepage = "https://github.com/SylEleuth/gruvbox-plus-icon-pack";
