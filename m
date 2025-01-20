From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-desktop: fix and enable strictDeps
Date: Mon, 20 Jan 2025 15:41:46 +0000
Message-ID: <375331.patch.28d1c1799cde@nixpkgs.nixlore.dev>
In-Reply-To: <375331@nixpkgs.nixlore.dev>
References: <375331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375331/commits/28d1c1799cdef16620b6c15cdccd1475ef8526ec
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index bfa7e9bcfeb9..49231cee5ac2 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -69,25 +69,25 @@ let
       hash = "sha512-3ofO4a8HDWeUfjsv+4A5bC0jlQwxIew1CnL39Oa0bjnqShwRQjMW1vSHOjsJ1AHMkbp3h5W/2tFRxPL2C/Heqg==";
     };
 
-    nativeBuildInputs = [ squashfsTools ];
+    nativeBuildInputs = [
+      autoPatchelfHook
+      makeShellWrapper
+      squashfsTools
+    ];
 
     buildInputs = [
       alsa-lib
-      autoPatchelfHook
       dbus
       elfutils
       expat
       glib
-      glibc
       libGL
       libapparmor
       libbsd
       libedit
       libffi_3_3
       libgcrypt
-      makeShellWrapper
       sqlite
-      squashfsTools
       stdenv.cc.cc
       tcp_wrappers
       udev
@@ -97,6 +97,8 @@ let
       zstd
     ];
 
+    strictDeps = true;
+
     unpackPhase = ''
       runHook preUnpack
       unsquashfs "$src"
