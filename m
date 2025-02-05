From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] polaris-web: drop, move to polaris.web
Date: Wed, 05 Feb 2025 15:50:39 +0000
Message-ID: <379645.patch.4fa1ab371a39@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645/commits/4fa1ab371a3935ad63040950a728eab1d726eaa6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/polaris/default.nix | 30 ++++++++++++++++++------------
 pkgs/top-level/aliases.nix       |  1 +
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
index c22431f4c0a8..289fd8f6a900 100644
--- a/pkgs/servers/polaris/default.nix
+++ b/pkgs/servers/polaris/default.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, nix-update-script
-, polaris-web
-, darwin
-, nixosTests
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  darwin,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +20,8 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-7VgDySL3LWEuf9ee+w3Wpv3WCNA7DBYFaMMmP7BE/rc=";
   };
 
+  web-assets = callPackage ./web.nix { };
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-/YvLcawEBpF76evByQ0WMZ9dic5vFcsydbO/6TfN+ts=";
 
@@ -27,9 +30,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   # Compile-time environment variables for where to find assets needed at runtime
-  env = {
-    POLARIS_WEB_DIR = "${polaris-web}/share/polaris-web";
-  };
+  env.POLARIS_WEB_DIR = "${web-assets}/share/polaris-web";
 
   preCheck = ''
     # 'Err' value: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
@@ -46,7 +47,12 @@ rustPlatform.buildRustPackage rec {
   __darwinAllowLocalNetworking = true;
 
   passthru.tests.nixos = nixosTests.polaris;
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "web-assets"
+    ];
+  };
 
   meta = {
     description = "Self-host your music collection, and access it from any computer and mobile device";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 712e0e62d8b5..ad5b2867b4ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1209,6 +1209,7 @@ mapAliases {
   plots = throw "'plots' has been replaced by 'gnome-graphs'"; # Added 2025-02-05
   pltScheme = racket; # just to be sure
   poac = cabinpkg; # Added 2025-01-22
+  polaris-web = polaris.web-assets; # Added 2025-03-20
   polkit-kde-agent = throw ''
     The top-level polkit-kde-agent alias has been removed.
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34ef087548c4..84b80b6ab97e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4646,8 +4646,6 @@ with pkgs;
 
   polaris = callPackage ../servers/polaris { };
 
-  polaris-web = callPackage ../servers/polaris/web.nix { };
-
   projectlibre = callPackage ../applications/misc/projectlibre {
     jre = jre8;
     jdk = jdk8;
