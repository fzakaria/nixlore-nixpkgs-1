From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] libical: fix introspection default
Date: Tue, 15 Jul 2025 10:59:44 +0000
Message-ID: <425387.patch.093eac6f3e7f@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/093eac6f3e7f9236ca19818e38c7bd4a23c41f53
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same default used across Nixpkgs, and fixes it trying to
use introspection in static builds.
---
 pkgs/by-name/li/libical/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index 7eeed0f33b2c..e15d249db9f4 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   pkgsBuildBuild,
-  pkgsBuildHost,
   cmake,
   glib,
   icu,
@@ -15,7 +14,10 @@
   python3,
   tzdata,
   fixDarwinDylibNames,
-  withIntrospection ? stdenv.hostPlatform.emulatorAvailable pkgsBuildHost,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
   gobject-introspection,
   vala,
 }:
