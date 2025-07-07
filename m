From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@imba.oeaw.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayfx-unwrapped: 0.5 -> 0.5.3; scenefx: 0.2.1 -> 0.4.1
Date: Mon, 07 Jul 2025 19:08:48 +0000
Message-ID: <423292.patch.21f99d521b51@nixpkgs.nixlore.dev>
In-Reply-To: <423292@nixpkgs.nixlore.dev>
References: <423292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423292/commits/21f99d521b515beb090958530b1cf1230ca90bb6
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenefx/package.nix          | 12 ++++++++----
 pkgs/by-name/sw/swayfx-unwrapped/package.nix |  8 ++++----
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
index 68cfb21b6591..dcca05672071 100644
--- a/pkgs/by-name/sc/scenefx/package.nix
+++ b/pkgs/by-name/sc/scenefx/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   meson,
   ninja,
-  wlroots_0_18,
+  wlroots_0_19,
   scdoc,
   pkg-config,
   wayland,
@@ -14,6 +14,8 @@
   wayland-protocols,
   libGL,
   libgbm,
+  libxcb,
+  xcbutilwm,
   validatePkgConfig,
   testers,
   wayland-scanner,
@@ -21,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scenefx";
-  version = "0.2.1";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "wlrfx";
     repo = "scenefx";
     tag = finalAttrs.version;
-    hash = "sha256-BLIADMQwPJUtl6hFBhh5/xyYwLFDnNQz0RtgWO/Ua8s=";
+    hash = "sha256-XD5EcquaHBg5spsN06fPHAjVCb1vOMM7oxmjZZ/PxIE=";
   };
 
   strictDeps = true;
@@ -48,10 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxkbcommon
     libgbm
+    libxcb
+    xcbutilwm
     pixman
     wayland
     wayland-protocols
-    wlroots_0_18
+    wlroots_0_19
   ];
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index fecda4c05bb8..9f08cd286321 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -25,7 +25,7 @@
   scenefx,
   wayland-scanner,
   xcbutilwm,
-  wlroots_0_18,
+  wlroots_0_19,
   testers,
   nixosTests,
   # Used by the NixOS module:
@@ -44,13 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
     ;
 
   pname = "swayfx-unwrapped";
-  version = "0.5";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "WillPower3309";
     repo = "swayfx";
     tag = finalAttrs.version;
-    hash = "sha256-gdab7zkjp/S7YVCP1t/OfOdUXZRwNvNSuRFGWEJScF8=";
+    hash = "sha256-TZNN5pQhH/10DfntCfGHL1kuAceLMYbxwa4RFq7OmrQ=";
   };
 
   patches =
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     scenefx
     wayland
     wayland-protocols
-    (wlroots_0_18.override { inherit (finalAttrs) enableXWayland; })
+    (wlroots_0_19.override { inherit (finalAttrs) enableXWayland; })
   ] ++ lib.optionals finalAttrs.enableXWayland [ xcbutilwm ];
 
   mesonFlags =
