From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] authenticator: remove unneeded glycin-loaders dependency
Date: Thu, 12 Dec 2024 12:11:12 +0000
Message-ID: <364572.patch.16ab70a3858a@nixpkgs.nixlore.dev>
In-Reply-To: <364572@nixpkgs.nixlore.dev>
References: <364572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364572/commits/16ab70a3858a62446ad29ef24af58b9416290df1
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authenticator/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/au/authenticator/package.nix b/pkgs/by-name/au/authenticator/package.nix
index 082bada63e83..d17ae0756f47 100644
--- a/pkgs/by-name/au/authenticator/package.nix
+++ b/pkgs/by-name/au/authenticator/package.nix
@@ -21,7 +21,6 @@
   sqlite,
   wayland,
   zbar,
-  glycin-loaders,
   nix-update-script,
 }:
 
@@ -78,8 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       # vp8enc preset
       --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
-      # See https://gitlab.gnome.org/sophie-h/glycin/-/blob/0.1.beta.2/glycin/src/config.rs#L44
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
     )
   '';
 
