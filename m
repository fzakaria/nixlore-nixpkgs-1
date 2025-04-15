From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperhdr: 20.0.0.0 -> 21.0.0.0
Date: Tue, 15 Apr 2025 19:54:19 +0000
Message-ID: <398965.patch.d4fd88cf17d3@nixpkgs.nixlore.dev>
In-Reply-To: <398965@nixpkgs.nixlore.dev>
References: <398965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398965/commits/d4fd88cf17d3353a75ee4785740811471e113fa3
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperhdr/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
index f6dafbde43d3..9648a5568621 100644
--- a/pkgs/by-name/hy/hyperhdr/package.nix
+++ b/pkgs/by-name/hy/hyperhdr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   alsa-lib,
@@ -13,6 +14,7 @@
   qt6Packages,
   qmqtt,
   xz,
+  sdbus-cpp_2,
 }:
 
 let
@@ -23,13 +25,15 @@ in
 
 stdenv.mkDerivation rec {
   pname = "hyperhdr";
-  version = "20.0.0.0";
+  version = "21.0.0.0";
 
   src = fetchFromGitHub {
     owner = "awawa-dev";
     repo = "HyperHDR";
     tag = "v${version}";
-    hash = "sha256-agIWtDlMwjD0sGX2ntFwqROzUsl8tY3nRbmFvvOVh4o=";
+    hash = "sha256-S4in3fVjbkPfQe7ubuoUJ6AKha2luSjZPFS55aSo2jU=";
+    fetchSubmodules = true;
+    deepClone = true;
   };
 
   nativeBuildInputs = [
@@ -38,8 +42,19 @@ stdenv.mkDerivation rec {
     qt6Packages.wrapQtAppsHook
   ];
 
+  patches = [
+    # https://github.com/awawa-dev/HyperHDR/pull/1140
+    # This can be removed on next release
+    (fetchpatch {
+      name = "USE_SYSTEM_SDBUS_CPP_LIBS";
+      url = "https://github.com/awawa-dev/HyperHDR/pull/1140.patch";
+      hash = "sha256-Fuog++K3qaDeC/HymLPl5RF0yolNFL891EY4f36ILwE=";
+    })
+  ];
+
   cmakeFlags = [
     "-DPLATFORM=linux"
+    (cmakeBool "USE_SYSTEM_SDBUS_CPP_LIBS" true)
     (cmakeBool "USE_SYSTEM_MQTT_LIBS" true)
     (cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
     (cmakeBool "USE_SYSTEM_MBEDTLS_LIBS" true)
@@ -56,6 +71,7 @@ stdenv.mkDerivation rec {
     qt6Packages.qtbase
     qt6Packages.qtserialport
     xz
+    sdbus-cpp_2
   ];
 
   meta = with lib; {
