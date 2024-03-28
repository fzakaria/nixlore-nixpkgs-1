From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libfprint-2-tod1-vfs0090: remove libfprint dependency
Date: Thu, 28 Mar 2024 01:39:53 +0000
Message-ID: <299624.patch.daa269e09bfc@nixpkgs.nixlore.dev>
In-Reply-To: <299624@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624/commits/daa269e09bfc3a7549485709d380b7804e3ec6d2
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not actually used by the package. Only the libfprint-tod fork is.

Change-Id: Id072b4673d2864e763f5149bdc2c58015c0d2fbb
---
 .../libraries/libfprint-2-tod1-vfs0090/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
index 840f8e227153..eb6f6d01f7fa 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitLab, pkg-config, libfprint, libfprint-tod, gusb, udev, nss, openssl, meson, pixman, ninja, glib }:
+{ stdenv, lib, fetchFromGitLab, pkg-config, libfprint-tod, gusb, udev, nss, openssl, meson, pixman, ninja, glib }:
 stdenv.mkDerivation {
   pname = "libfprint-2-tod1-vfs0090";
   version = "0.8.5";
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
   ];
 
   nativeBuildInputs = [ pkg-config meson ninja ];
-  buildInputs = [ libfprint libfprint-tod glib gusb udev nss openssl pixman ];
+  buildInputs = [ libfprint-tod glib gusb udev nss openssl pixman ];
 
   installPhase = ''
     runHook preInstall
