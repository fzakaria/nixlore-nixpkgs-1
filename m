From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Fri, 29 Nov 2024 10:40:22 +0000
Message-ID: <360101.patch.781f6bb90be4@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101/commits/781f6bb90be4523d0af8762e221086894cc8049e
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix
index 93b8347e5ccc..30bc90b53a1d 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix
@@ -13,6 +13,7 @@
   librsvg,
   meson,
   ninja,
+  nautilus,
   pkg-config,
   wayland,
   wayland-scanner,
@@ -67,6 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     }"
   '';
 
+  propagatedUserEnvPkgs = [
+    nautilus
+  ];
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "xdg-desktop-portal-gnome";
