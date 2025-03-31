From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilab-bin: 6.1.1 -> 2026.1.0
Date: Mon, 31 Mar 2025 07:11:18 +0000
Message-ID: <394823.patch.258f506aad97@nixpkgs.nixlore.dev>
In-Reply-To: <394823@nixpkgs.nixlore.dev>
References: <394823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394823/commits/258f506aad97efff05de4b8e42eac36f80009ae4
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch both sources to their current upstream locations:
the Linux artifact is now published as
scilab-2026.1.0.bin.x86_64-linux-gnu.tar.xz, and the macOS
bundle comes from scilab.org rather than the UTC mirror.

2026.1.0 bundles JCEF (Chromium Embedded Framework), so
autoPatchelfHook needs more libraries to patch libcef.so,
libnativewindow_drm.so and libnewt_drm.so. Add them,
modelled on google-chrome.

Co-Authored-By: opencode <noreply@opencode.ai>
---
 pkgs/by-name/sc/scilab-bin/package.nix | 42 +++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index f8372ca0abbb..8f3f5e06bdef 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -6,12 +6,28 @@
   undmg,
   autoPatchelfHook,
   alsa-lib,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  glib,
+  libdrm,
+  libglvnd,
+  libxkbcommon,
+  mesa,
   ncurses5,
+  nspr,
+  nss,
+  pango,
+  udev,
   libxxf86vm,
   libxtst,
   libxrender,
   libxrandr,
   libxi,
+  libxcomposite,
+  libxdamage,
   libxft,
   libxext,
   libxcursor,
@@ -20,16 +36,16 @@
 
 let
   pname = "scilab-bin";
-  version = "6.1.1";
+  version = "2026.1.0";
 
   srcs = {
     aarch64-darwin = fetchurl {
-      url = "https://www.utc.fr/~mottelet/scilab/download/${version}/scilab-${version}-accelerate-arm64.dmg";
-      sha256 = "sha256-L4dxD8R8bY5nd+4oDs5Yk0LlNsFykLnAM+oN/O87SRI=";
+      url = "https://www.scilab.org/download/${version}/scilab-${version}-arm64.dmg";
+      hash = "sha256-qG5osaeUiPEkUHu8q4lr+zhkxhpbHOlxVa1dSYRGOLc=";
     };
     x86_64-linux = fetchurl {
-      url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.linux-x86_64.tar.gz";
-      sha256 = "sha256-PuGnz2YdAhriavwnuf5Qyy0cnCeRHlWC6dQzfr7bLHk=";
+      url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.x86_64-linux-gnu.tar.xz";
+      hash = "sha256-lncn1r5QfxO1Kss2jj/UAfCr7MKfLJIAlMs6maBAvck=";
     };
   };
   src =
@@ -89,10 +105,26 @@ let
 
     buildInputs = [
       alsa-lib
+      at-spi2-core
+      atk
+      cairo
+      cups
+      dbus
+      glib
+      libdrm
+      libglvnd
+      libxkbcommon
+      mesa
       ncurses5
+      nspr
+      nss
+      pango
       stdenv.cc.cc
+      udev
       libx11
       libxcursor
+      libxcomposite
+      libxdamage
       libxext
       libxft
       libxi
