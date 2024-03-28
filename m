From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libfprint-2-tod1-vfs0090: fix compilation with libfprint-tod 1.92.0+
Date: Thu, 28 Mar 2024 01:39:54 +0000
Message-ID: <299624.patch.363bfcab4577@nixpkgs.nixlore.dev>
In-Reply-To: <299624@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624/commits/363bfcab45771ac0281e73381d49e21bf59cb393
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some APIs were changed in this version, in an incompatible fashion.

Change-Id: I9f312a54329c1f1877ddf451587ddf4fca9aabaf
---
 .../libraries/libfprint-2-tod1-vfs0090/default.nix        | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
index eb6f6d01f7fa..cebb9d110f18 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitLab, pkg-config, libfprint-tod, gusb, udev, nss, openssl, meson, pixman, ninja, glib }:
+{ stdenv, lib, fetchFromGitLab, fetchpatch2, pkg-config, libfprint-tod, gusb, udev, nss, openssl, meson, pixman, ninja, glib }:
 stdenv.mkDerivation {
   pname = "libfprint-2-tod1-vfs0090";
   version = "0.8.5";
@@ -16,6 +16,12 @@ stdenv.mkDerivation {
     ./0001-vfs0090-add-missing-explicit-dependencies-in-meson.b.patch
     # TODO remove once https://gitlab.freedesktop.org/3v1n0/libfprint-tod-vfs0090/-/merge_requests/2 is merged
     ./0002-vfs0090-add-missing-linux-limits.h-include.patch
+
+    # Fix compilation with libfprint-tod 1.92.0+
+    (fetchpatch2 {
+      url = "https://gitlab.com/bingch/libfprint-tod-vfs0090/-/commit/f3d21720592bd0b8b233cf6e8a1adc668d5a769e.patch";
+      hash = "sha256-CjBucbuat6v3HGTarZOCP11GnvRiItZtEakdI63ZX5Y=";
+    })
   ];
 
   nativeBuildInputs = [ pkg-config meson ninja ];
