From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: add withSystemd option
Date: Fri, 09 May 2025 13:54:34 +0000
Message-ID: <405583.patch.e6108c4984f5@nixpkgs.nixlore.dev>
In-Reply-To: <405583@nixpkgs.nixlore.dev>
References: <405583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405583/commits/e6108c4984f56187cba350d5748aa60427d2affc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/xwayland.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index 99c9aabbbbdd..22dc42512bcc 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -40,6 +40,7 @@
   pixman,
   stdenv,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -107,7 +108,6 @@ stdenv.mkDerivation rec {
       mesa-gl-headers
       openssl
       pixman
-      systemd
       wayland
       wayland-protocols
       xkbcomp
@@ -115,6 +115,7 @@ stdenv.mkDerivation rec {
       xtrans
       zlib
     ]
+    ++ lib.optionals withSystemd [ systemd ]
     ++ lib.optionals withLibunwind [
       libunwind
     ];
@@ -127,10 +128,13 @@ stdenv.mkDerivation rec {
     (lib.mesonBool "libunwind" withLibunwind)
   ];
 
-  passthru.updateScript = gitUpdater {
-    # No nicer place to find latest release.
-    url = "https://gitlab.freedesktop.org/xorg/xserver.git";
-    rev-prefix = "xwayland-";
+  passthru = {
+    features = { inherit withSystemd withLibunwind; };
+    updateScript = gitUpdater {
+      # No nicer place to find latest release.
+      url = "https://gitlab.freedesktop.org/xorg/xserver.git";
+      rev-prefix = "xwayland-";
+    };
   };
 
   meta = with lib; {
