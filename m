From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] intel-vaapi-driver: Format using nixfmt-rfc-style
Date: Sun, 27 Oct 2024 13:33:07 +0000
Message-ID: <351663.patch.4cbb3cb26073@nixpkgs.nixlore.dev>
In-Reply-To: <351663@nixpkgs.nixlore.dev>
References: <351663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351663/commits/4cbb3cb26073aed0d548111901ba621ee517fedb
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/intel-vaapi-driver/default.nix  | 55 +++++++++++++++----
 1 file changed, 43 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/intel-vaapi-driver/default.nix b/pkgs/development/libraries/intel-vaapi-driver/default.nix
index 9f9e2f2bbd40..19135ed2692e 100644
--- a/pkgs/development/libraries/intel-vaapi-driver/default.nix
+++ b/pkgs/development/libraries/intel-vaapi-driver/default.nix
@@ -1,8 +1,22 @@
-{ lib, stdenv, fetchFromGitHub
-, autoreconfHook, gnum4, pkg-config, python3, wayland-scanner
-, intel-gpu-tools, libdrm, libva, libX11, libGL, wayland, libXext
-, enableHybridCodec ? false, vaapi-intel-hybrid
-, enableGui ? true
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  gnum4,
+  pkg-config,
+  python3,
+  wayland-scanner,
+  intel-gpu-tools,
+  libdrm,
+  libva,
+  libX11,
+  libGL,
+  wayland,
+  libXext,
+  enableHybridCodec ? false,
+  vaapi-intel-hybrid,
+  enableGui ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -10,9 +24,9 @@ stdenv.mkDerivation rec {
   version = "2.4.1";
 
   src = fetchFromGitHub {
-    owner  = "intel";
-    repo   = "intel-vaapi-driver";
-    rev    = version;
+    owner = "intel";
+    repo = "intel-vaapi-driver";
+    rev = version;
     sha256 = "1cidki3av9wnkgwi7fklxbg3bh6kysf8w3fk2qadjr05a92mx3zp";
   };
 
@@ -29,11 +43,25 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional enableHybridCodec "--enable-hybrid-codec";
 
   nativeBuildInputs = [
-    autoreconfHook gnum4 pkg-config python3 wayland-scanner
+    autoreconfHook
+    gnum4
+    pkg-config
+    python3
+    wayland-scanner
   ];
 
-  buildInputs = [ intel-gpu-tools libdrm libva ]
-    ++ lib.optionals enableGui [ libX11 libXext libGL wayland ]
+  buildInputs =
+    [
+      intel-gpu-tools
+      libdrm
+      libva
+    ]
+    ++ lib.optionals enableGui [
+      libX11
+      libXext
+      libGL
+      wayland
+    ]
     ++ lib.optional enableHybridCodec vaapi-intel-hybrid;
 
   enableParallelBuilding = true;
@@ -52,7 +80,10 @@ stdenv.mkDerivation rec {
       processing. It consists of a main library and driver-specific acceleration
       backends for each supported hardware vendor.
     '';
-    platforms = [ "x86_64-linux" "i686-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
     maintainers = with maintainers; [ SuperSandro2000 ];
   };
 }
