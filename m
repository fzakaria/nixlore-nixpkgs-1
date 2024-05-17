From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libratbag: fix ratbagctl execution
Date: Fri, 17 May 2024 09:50:10 +0000
Message-ID: <312411.patch.69ff3b14cc83@nixpkgs.nixlore.dev>
In-Reply-To: <312411@nixpkgs.nixlore.dev>
References: <312411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312411/commits/69ff3b14cc83aaaba20c71a4c635292663d68715
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires gobject-introspection, don't ask me why a CLI has any need for that.
---
 pkgs/os-specific/linux/libratbag/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
index a35ab1dcc01c..76a4fa64a2c9 100644
--- a/pkgs/os-specific/linux/libratbag/default.nix
+++ b/pkgs/os-specific/linux/libratbag/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config
 , glib, systemd, udev, libevdev, gitMinimal, check, valgrind, swig, python3
-, json-glib, libunistring }:
+, json-glib, libunistring, wrapGAppsHook3, gobject-introspection }:
 
 stdenv.mkDerivation rec {
   pname = "libratbag";
@@ -14,12 +14,13 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    meson ninja pkg-config gitMinimal swig check valgrind
+    meson ninja pkg-config gitMinimal swig check valgrind wrapGAppsHook3
   ];
 
   buildInputs = [
     glib systemd udev libevdev json-glib libunistring
     (python3.withPackages (ps: with ps; [ evdev pygobject3 ]))
+    gobject-introspection # ratbagctl needs this
   ];
 
   mesonFlags = [
