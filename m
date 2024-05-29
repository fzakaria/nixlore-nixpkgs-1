From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libratbag: fix ratbagctl dependencies
Date: Wed, 29 May 2024 14:52:34 +0000
Message-ID: <315652.patch.6b0333d44533@nixpkgs.nixlore.dev>
In-Reply-To: <315652@nixpkgs.nixlore.dev>
References: <315652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315652/commits/6b0333d4453373b03a48e575ab9bbbf0ce2e85a8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libratbag/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
index a35ab1dcc01c..4448e9bd2014 100644
--- a/pkgs/os-specific/linux/libratbag/default.nix
+++ b/pkgs/os-specific/linux/libratbag/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config
 , glib, systemd, udev, libevdev, gitMinimal, check, valgrind, swig, python3
-, json-glib, libunistring }:
+, json-glib, libunistring, wrapGAppsNoGuiHook, gobject-introspection }:
 
 stdenv.mkDerivation rec {
   pname = "libratbag";
@@ -15,13 +15,20 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     meson ninja pkg-config gitMinimal swig check valgrind
+    wrapGAppsNoGuiHook
+    gobject-introspection
   ];
 
   buildInputs = [
     glib systemd udev libevdev json-glib libunistring
-    (python3.withPackages (ps: with ps; [ evdev pygobject3 ]))
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "${python3.pkgs.makePythonPath [ python3.pkgs.evdev python3.pkgs.pygobject3 ]}"
+    )
+  '';
+
   mesonFlags = [
     "-Dsystemd-unit-dir=./lib/systemd/system/"
   ];
