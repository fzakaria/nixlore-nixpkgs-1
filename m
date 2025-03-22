From: "maeve" <maeve@oa.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: fix aad sync adds additional deps and SSL cert file required for AAD accounts to sync properly
Date: Sat, 22 Mar 2025 14:51:43 +0000
Message-ID: <392113.patch.1f819fdf63f4@nixpkgs.nixlore.dev>
In-Reply-To: <392113@nixpkgs.nixlore.dev>
References: <392113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392113/commits/1f819fdf63f4fc9d1784eb8e3bcce7c358f2336a
X-GitHub-Login: anna-oake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be650c205bc493374dd2ca083c21e35565478cb6)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index ae77e475ee61..47ce0e8e8e66 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -92,6 +92,10 @@
   # For Vulkan support (--enable-features=Vulkan)
   addDriverRunpath,
 
+  # Edge AAD sync
+  cacert,
+  libsecret,
+
   # Edge Specific
   libuuid,
 }:
@@ -107,6 +111,7 @@ let
       at-spi2-core
       atk
       bzip2
+      cacert
       cairo
       coreutils
       cups
@@ -156,6 +161,7 @@ let
       vulkan-loader
       wayland
       wget
+      libsecret
       libuuid
     ]
     ++ lib.optional pulseSupport libpulseaudio
@@ -249,6 +255,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH            : "$binpath" \
       --suffix PATH            : "${lib.makeBinPath [ xdg-utils ]}" \
       --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addDriverRunpath.driverLink}/share" \
+      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
       --set CHROME_WRAPPER  "microsoft-edge-$dist" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
       --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'" \
