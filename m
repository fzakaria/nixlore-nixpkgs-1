From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] gnome-settings-daemon48: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:06:48 +0000
Message-ID: <598338.patch.031fedfe9c5c@nixpkgs.nixlore.dev>
In-Reply-To: <598338@nixpkgs.nixlore.dev>
References: <598338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598338/commits/031fedfe9c5c0a18fafec32ede05c4066e899ec3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-settings-daemon48/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
index 6ab46d33b8bd..de80157cecf1 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
@@ -4,6 +4,7 @@
   replaceVars,
   buildPackages,
   fetchurl,
+  bashNonInteractive,
   meson,
   ninja,
   pkg-config,
@@ -64,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -80,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of Xwayland-session.d/00-xrdb
     gtk3
     glib
     gsettings-desktop-schemas
