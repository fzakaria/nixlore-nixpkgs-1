From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcanberra: add withSystemd option
Date: Fri, 09 May 2025 13:58:48 +0000
Message-ID: <405587.patch.2964e7523e7e@nixpkgs.nixlore.dev>
In-Reply-To: <405587@nixpkgs.nixlore.dev>
References: <405587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405587/commits/2964e7523e7ec542416c3cd404ffe51cb0cd94f8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcanberra/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index 524a5cb908e7..441a47928ed2 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -13,8 +13,9 @@
   libvorbis,
   libcap,
   systemd,
-  withAlsa ? stdenv.hostPlatform.isLinux,
   alsa-lib,
+  withAlsa ? stdenv.hostPlatform.isLinux,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation rec {
@@ -47,8 +48,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional (gtkSupport == "gtk3") gtk3-x11
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libcap
-      systemd
     ]
+    ++ lib.optional withSystemd systemd
     ++ lib.optional withAlsa alsa-lib;
 
   configureFlags =
@@ -82,9 +83,13 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  passthru = lib.optionalAttrs (gtkSupport != null) {
-    gtkModule = if gtkSupport == "gtk2" then "/lib/gtk-2.0" else "/lib/gtk-3.0/";
-  };
+  passthru =
+    {
+      features = { inherit withAlsa withSystemd; };
+    }
+    // lib.optionalAttrs (gtkSupport != null) {
+      gtkModule = if gtkSupport == "gtk2" then "/lib/gtk-2.0" else "/lib/gtk-3.0/";
+    };
 
   meta = with lib; {
     description = "Implementation of the XDG Sound Theme and Name Specifications";
