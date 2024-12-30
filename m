From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_notify-osd:_0.9.24_=E2=86=92_0.9.35+20.04.20191129?=
Date: Mon, 30 Dec 2024 05:42:59 +0000
Message-ID: <369308.patch.5f7c8194f5b4@nixpkgs.nixlore.dev>
In-Reply-To: <369308@nixpkgs.nixlore.dev>
References: <369308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369308/commits/5f7c8194f5b4d0f904ad40af7476d0fb0a587d15
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Borrowed build changes from Arch’s notify-osd + Nixpkgs’s
notify-osd-customizable.

It would be wonderful if Nixpkgs, like Arch, could self-host their code
forge so we weren’t required to have accounts with or interact with
proprietary, US-based Microsoft GitHub.
---
 pkgs/by-name/no/notify-osd/package.nix | 34 +++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/notify-osd/package.nix b/pkgs/by-name/no/notify-osd/package.nix
index 0d880657823d..c6d0758fcfe2 100644
--- a/pkgs/by-name/no/notify-osd/package.nix
+++ b/pkgs/by-name/no/notify-osd/package.nix
@@ -1,38 +1,60 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
   pkg-config,
   glib,
   libwnck,
   libnotify,
+  libtool,
   dbus-glib,
   makeWrapper,
+  gnome-common,
   gsettings-desktop-schemas,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "notify-osd";
-  version = "0.9.34";
+  version = "0.9.35+20.04.20191129";
 
-  src = fetchurl {
-    url = "https://launchpad.net/notify-osd/precise/${finalAttrs.version}/+download/notify-osd-${finalAttrs.version}.tar.gz";
-    sha256 = "0g5a7a680b05x27apz0y1ldl5csxpp152wqi42s107jymbp0s20j";
+  src = fetchzip {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+files/notify-osd_${finalAttrs.version}.orig.tar.gz";
+    sha256 = "sha256-aSU83HoWhHZtob8NFHFYNUIIZAecvQ/p0z62KMlQNCU=";
+    stripRoot = false;
   };
 
   nativeBuildInputs = [
     pkg-config
     makeWrapper
+    libtool
   ];
+
   buildInputs = [
     glib
     libwnck
     libnotify
     dbus-glib
     gsettings-desktop-schemas
+    gnome-common
   ];
 
-  configureFlags = [ "--libexecdir=$(out)/bin" ];
+  env = {
+    NIX_CFLAGS_COMPILE = "-fpermissive";
+  };
+
+  # deprecated function: g_memdup
+  postPatch = ''
+    substituteInPlace src/stack.c \
+      --replace-fail "g_memdup" "g_memdup2"
+  '';
+
+  preConfigure = ''
+    NOCONFIGURE=1 ./autogen.sh
+  '';
+
+  configureFlags = [
+    ''--libexecdir=$(out)/bin''
+  ];
 
   preFixup = ''
     wrapProgram "$out/bin/notify-osd" \
