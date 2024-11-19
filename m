From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 14:50:03 +0000
Message-ID: <357296.patch.24968a7dc125@nixpkgs.nixlore.dev>
In-Reply-To: <357296@nixpkgs.nixlore.dev>
References: <357296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357296/commits/24968a7dc1256a20d0eef644fb526ad61f91cdb0
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnspeep/package.nix |  7 +++++-
 pkgs/by-name/ki/kile-wl/package.nix |  7 +++++-
 pkgs/by-name/pw/pw-viz/package.nix  | 33 +++++++++++++++++------------
 3 files changed, 32 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/dn/dnspeep/package.nix b/pkgs/by-name/dn/dnspeep/package.nix
index 73edd9724a0a..fbf971c95938 100644
--- a/pkgs/by-name/dn/dnspeep/package.nix
+++ b/pkgs/by-name/dn/dnspeep/package.nix
@@ -1,4 +1,9 @@
-{ lib, rustPlatform, fetchFromGitHub, libpcap }:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  libpcap,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "dnspeep";
diff --git a/pkgs/by-name/ki/kile-wl/package.nix b/pkgs/by-name/ki/kile-wl/package.nix
index a5f05c473f38..0cb0da0c5bf8 100644
--- a/pkgs/by-name/ki/kile-wl/package.nix
+++ b/pkgs/by-name/ki/kile-wl/package.nix
@@ -1,4 +1,9 @@
-{ lib, fetchFromGitLab, unstableGitUpdater, rustPlatform }:
+{
+  lib,
+  fetchFromGitLab,
+  unstableGitUpdater,
+  rustPlatform,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "kile-wl";
diff --git a/pkgs/by-name/pw/pw-viz/package.nix b/pkgs/by-name/pw/pw-viz/package.nix
index 25a4978d9885..e48711799b9a 100644
--- a/pkgs/by-name/pw/pw-viz/package.nix
+++ b/pkgs/by-name/pw/pw-viz/package.nix
@@ -1,15 +1,16 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, expat
-, fontconfig
-, freetype
-, libGL
-, libxkbcommon
-, pipewire
-, wayland
-, xorg
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  expat,
+  fontconfig,
+  freetype,
+  libGL,
+  libxkbcommon,
+  pipewire,
+  wayland,
+  xorg,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -49,7 +50,13 @@ rustPlatform.buildRustPackage rec {
 
   postFixup = ''
     patchelf $out/bin/pw-viz \
-      --add-rpath ${lib.makeLibraryPath [ libGL libxkbcommon wayland ]}
+      --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          libxkbcommon
+          wayland
+        ]
+      }
   '';
 
   # enables pipewire API deprecated in 0.3.64
