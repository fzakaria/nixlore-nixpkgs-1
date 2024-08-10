From: "Giancarlo Bonvenuto" <giancarlo.bonvenuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update package.nix
Date: Sat, 10 Aug 2024 18:56:08 +0000
Message-ID: <333752.patch.35ef2d8fb685@nixpkgs.nixlore.dev>
In-Reply-To: <333752@nixpkgs.nixlore.dev>
References: <333752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333752/commits/35ef2d8fb68551abcf2462ec916119904c411bfe
X-GitHub-Login: gBonvenuto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applied nixfmt-rfc-style
---
 pkgs/by-name/ze/zephyr-sdk/package.nix | 53 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ze/zephyr-sdk/package.nix b/pkgs/by-name/ze/zephyr-sdk/package.nix
index 201796064cf4..621849e8722b 100644
--- a/pkgs/by-name/ze/zephyr-sdk/package.nix
+++ b/pkgs/by-name/ze/zephyr-sdk/package.nix
@@ -1,5 +1,13 @@
-{ stdenvNoCC, fetchurl, cacert, which, wget, cmake, lib
-, system ? builtins.currentSystem }:
+{
+  stdenvNoCC,
+  fetchurl,
+  cacert,
+  which,
+  wget,
+  cmake,
+  lib,
+  system ? builtins.currentSystem,
+}:
 let
   pname = "zephyr-sdk";
   version = "0.16.8";
@@ -9,18 +17,21 @@ let
     x86_64-darwin = "macos-x86_64";
     aarch64-darwin = "macos-aarch64";
   };
-  url =
-    "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${version}/${pname}-${version}_${
-      system_fixup.${system}
-    }.tar.xz";
-in stdenvNoCC.mkDerivation {
+  url = "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${version}/${pname}-${version}_${system_fixup.${system}}.tar.xz";
+in
+stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchurl {
     inherit url;
     sha256 = "0smwgpzikdd1yxj1nw815qg6imfynjwql7pcy6m2ci8yfl940knb";
   };
   sourceRoot = ".";
-  nativeBuildInputs = [ cacert which wget cmake ];
+  nativeBuildInputs = [
+    cacert
+    which
+    wget
+    cmake
+  ];
   dontUseCmakeConfigure = true;
 
   # Zephyr SDK contains multiple patched packages
@@ -37,18 +48,22 @@ in stdenvNoCC.mkDerivation {
 
   meta = with lib; {
     description = "Software Develpment Kit for Zephyr RTOS";
-    longDescription =
-      "The Zephyr Software Development Kit (SDK) includes the toolchains for all supported target architectures as well as the host tools, such as QEMU and OpenOCD, for testing and debugging the Zephyr RTOS.";
+    longDescription = "The Zephyr Software Development Kit (SDK) includes the toolchains for all supported target architectures as well as the host tools, such as QEMU and OpenOCD, for testing and debugging the Zephyr RTOS.";
     homepage = "https://github.com/zephyrproject-rtos/sdk-ng";
     licence = licences.asl20;
-    platforms =
-      [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
-    maintainers = [{
-      email = "giancarlo.bonvenuto@gmail.com";
-      github = "gBonvenuto";
-      githubId = 25495557;
-      name = "Giancarlo Bonvenuto";
-    }];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = [
+      {
+        email = "giancarlo.bonvenuto@gmail.com";
+        github = "gBonvenuto";
+        githubId = 25495557;
+        name = "Giancarlo Bonvenuto";
+      }
+    ];
   };
-
 }
