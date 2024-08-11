From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_075/100]_snapshot:_46.3_=E2=86=92_47.beta?=
Date: Sun, 11 Aug 2024 13:55:57 +0000
Message-ID: <333911.patch.df1be2a8d9a7@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/df1be2a8d9a7a384afde8f1dd646e2fc7d851ce4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/snapshot/-/compare/46.3...47.beta

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
---
 .../graphics/snapshot/default.nix             | 28 +++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/snapshot/default.nix b/pkgs/applications/graphics/snapshot/default.nix
index d05bfe3e349b..419f58095600 100644
--- a/pkgs/applications/graphics/snapshot/default.nix
+++ b/pkgs/applications/graphics/snapshot/default.nix
@@ -1,9 +1,12 @@
 { stdenv
 , lib
 , fetchurl
+, glycin-loaders
 , cargo
 , desktop-file-utils
+, jq
 , meson
+, moreutils
 , ninja
 , pkg-config
 , rustc
@@ -12,23 +15,31 @@
 , gst_all_1
 , gtk4
 , libadwaita
+, libseccomp
 , pipewire
 , gnome
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snapshot";
-  version = "46.3";
+  version = "47.beta";
 
   src = fetchurl {
     url = "mirror://gnome/sources/snapshot/${lib.versions.major finalAttrs.version}/snapshot-${finalAttrs.version}.tar.xz";
-    hash = "sha256-RZV6BBX0VNY1MUkaoEeVzuDO1O3d1dj6DQAPXvBzW2c=";
+    hash = "sha256-0GxnNFes1huSi4pPZKC7S587QrTAOuOehzd2jZPRRrw=";
   };
 
+  patches = [
+    # Fix paths in glycin library
+    glycin-loaders.passthru.glycinPathsPatch
+  ];
+
   nativeBuildInputs = [
     cargo
     desktop-file-utils
+    jq
     meson
+    moreutils # sponge is used in postPatch
     ninja
     pkg-config
     rustc
@@ -40,16 +51,29 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-rs # for gtk4paintablesink
     gst_all_1.gstreamer
     gtk4
     libadwaita
+    libseccomp
     pipewire # for device provider
   ];
 
+  postPatch = ''
+    # Replace hash of file we patch in vendored glycin.
+    jq \
+      --arg hash "$(sha256sum vendor/glycin/src/sandbox.rs | cut -d' ' -f 1)" \
+      '.files."src/sandbox.rs" = $hash' \
+      vendor/glycin/.cargo-checksum.json \
+      | sponge vendor/glycin/.cargo-checksum.json
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(
       # vp8enc preset
       --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+      # See https://gitlab.gnome.org/sophie-h/glycin/-/blob/0.1.beta.2/glycin/src/config.rs#L44
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
     )
   '';
 
