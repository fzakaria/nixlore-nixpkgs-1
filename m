From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] Enable cross compiling of network manager plugin
Date: Tue, 10 Dec 2024 14:18:12 +0000
Message-ID: <363935.patch.971d7efc7b8f@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/971d7efc7b8f0457949447b607f5b0e2dd300f9d
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix | 1 +
 pkgs/by-name/ne/networkmanager-iodine/package.nix      | 3 +++
 pkgs/by-name/op/openfortivpn/package.nix               | 6 ++++--
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
index 7e927c650cdd..f62eebba3713 100644
--- a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
+++ b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
     gettext
     pkg-config
     file
+    glib
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ne/networkmanager-iodine/package.nix b/pkgs/by-name/ne/networkmanager-iodine/package.nix
index c1fea9dcb77d..ac15ba242aa9 100644
--- a/pkgs/by-name/ne/networkmanager-iodine/package.nix
+++ b/pkgs/by-name/ne/networkmanager-iodine/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation {
       libnma
     ];
 
+  # configure.ac:53: warning: macro 'AM_GLIB_GNU_GETTEXT' not found in library
+  strictDeps = false;
+
   configureFlags = [
     "--with-gnome=${if withGnome then "yes" else "no"}"
     "--localstatedir=/" # needed for the management socket under /run/NetworkManager
diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
index 5d416e01601f..948f220a1adb 100644
--- a/pkgs/by-name/op/openfortivpn/package.nix
+++ b/pkgs/by-name/op/openfortivpn/package.nix
@@ -6,6 +6,7 @@
 , openssl
 , ppp
 , systemd
+, glib
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 , withPpp ? stdenv.hostPlatform.isLinux
 }:
@@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
       --replace '$(DESTDIR)$(confdir)' /tmp
   '';
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ autoreconfHook pkg-config glib ];
 
   buildInputs = [
     openssl
@@ -39,7 +40,8 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc"
   ]
   ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-  ++ lib.optional withPpp "--with-pppd=${ppp}/bin/pppd";
+  ++ lib.optional withPpp "--with-pppd=${ppp}/bin/pppd"
+  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-proc";
 
   enableParallelBuilding = true;
 
