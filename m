From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] xwayland: build with mesa-gl-headers
Date: Wed, 05 Mar 2025 13:35:51 +0000
Message-ID: <387292.patch.5240588e6711@nixpkgs.nixlore.dev>
In-Reply-To: <387292@nixpkgs.nixlore.dev>
References: <387292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387292/commits/5240588e67114b9c19b16bd1e0bdc18408afe37f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/xwayland.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index 160bb3e41818..99c9aabbbbdd 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -1,4 +1,5 @@
 {
+  dri-pkgconfig-stub,
   egl-wayland,
   bash,
   libepoxy,
@@ -6,6 +7,7 @@
   fontutil,
   lib,
   libdecor,
+  libgbm,
   libei,
   libGL,
   libGLU,
@@ -30,7 +32,7 @@
   libxkbfile,
   libxshmfence,
   libxcvt,
-  mesa,
+  mesa-gl-headers,
   meson,
   ninja,
   openssl,
@@ -75,8 +77,10 @@ stdenv.mkDerivation rec {
   ];
   buildInputs =
     [
+      dri-pkgconfig-stub
       egl-wayland
       libdecor
+      libgbm
       libepoxy
       libei
       fontutil
@@ -100,7 +104,7 @@ stdenv.mkDerivation rec {
       libxkbfile
       libxshmfence
       libxcvt
-      mesa # uses dri_interface.h
+      mesa-gl-headers
       openssl
       pixman
       systemd
