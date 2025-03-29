From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/54] console-bridge: backport patch for CMake 4
Date: Sat, 29 Mar 2025 22:09:30 +0000
Message-ID: <394444.patch.ba146221fec4@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/ba146221fec42177b5f713b40e232ba74a484d8a
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guilhem Saurel <guilhem.saurel@laas.fr>
---
 pkgs/by-name/co/console-bridge/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/co/console-bridge/package.nix b/pkgs/by-name/co/console-bridge/package.nix
index 384f305977c9..653843bdb94e 100644
--- a/pkgs/by-name/co/console-bridge/package.nix
+++ b/pkgs/by-name/co/console-bridge/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   validatePkgConfig,
 }:
@@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-M3GocT0hodw3Sc2NHcFDiPVZ1XN7BqIUuYLW8OaXMqM=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "console-bridge-fix-cmake-4.patch";
+      url = "https://github.com/ros/console_bridge/commit/81ec67f6daf3cd19ef506e00f02efb1645597b9c.patch";
+      hash = "sha256-qSYnqjD+63lWBdtrXbTawt1OpiAO9uvT7R5KmfpUmwQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     validatePkgConfig
