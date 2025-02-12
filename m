From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flatpak: remove gtk-doc build input
Date: Wed, 12 Feb 2025 19:57:57 +0000
Message-ID: <381532.patch.ebe558a572c4@nixpkgs.nixlore.dev>
In-Reply-To: <381532@nixpkgs.nixlore.dev>
References: <381532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381532/commits/ebe558a572c4cea04285654f3e83eb765b11135f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this was previously used as a runtime library[1], but it
certainly doesn't seem to be any more.

Link: https://github.com/NixOS/nixpkgs/pull/334324#issuecomment-2289960336 [1]
---
 pkgs/by-name/fl/flatpak/package.nix | 49 ++++++++++++++---------------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 2c7f35e98324..09024ee72ac2 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -162,32 +162,29 @@ stdenv.mkDerivation (finalAttrs: {
       xmlto
     ];
 
-  buildInputs =
-    [
-      appstream
-      curl
-      dconf
-      fuse3
-      gdk-pixbuf
-      glib-networking
-      gpgme
-      gsettings-desktop-schemas
-      json-glib
-      libarchive
-      libcap
-      librsvg # for flatpak-validate-icon
-      libseccomp
-      libxml2
-      malcontent
-      polkit
-      python3
-      wayland
-      wayland-protocols
-      xorg.libXau
-      zstd
-    ]
-    ++ lib.optional withGtkDoc gtk-doc
-    ++ lib.optional withSystemd systemd;
+  buildInputs = [
+    appstream
+    curl
+    dconf
+    fuse3
+    gdk-pixbuf
+    glib-networking
+    gpgme
+    gsettings-desktop-schemas
+    json-glib
+    libarchive
+    libcap
+    librsvg # for flatpak-validate-icon
+    libseccomp
+    libxml2
+    malcontent
+    polkit
+    python3
+    wayland
+    wayland-protocols
+    xorg.libXau
+    zstd
+  ] ++ lib.optional withSystemd systemd;
 
   # Required by flatpak.pc
   propagatedBuildInputs = [
