From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inxi: nixfmt
Date: Fri, 20 Sep 2024 08:32:30 +0000
Message-ID: <343209.patch.a24ac09f0366@nixpkgs.nixlore.dev>
In-Reply-To: <343209@nixpkgs.nixlore.dev>
References: <343209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343209/commits/a24ac09f0366df565a264c4d2ffaab8323f48f1e
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/inxi/default.nix | 77 +++++++++++++++++++++++-------
 1 file changed, 59 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/system/inxi/default.nix b/pkgs/tools/system/inxi/default.nix
index 563ff69b4929..178914964528 100644
--- a/pkgs/tools/system/inxi/default.nix
+++ b/pkgs/tools/system/inxi/default.nix
@@ -1,26 +1,67 @@
-{ lib, stdenv, fetchFromGitea, perl, perlPackages, makeWrapper
-, ps, dnsutils # dig is recommended for multiple categories
-, withRecommends ? false # Install (almost) all recommended tools (see --recommends)
-, withRecommendedSystemPrograms ? withRecommends, util-linuxMinimal, dmidecode
-, file, hddtemp, iproute2, ipmitool, usbutils, kmod, lm_sensors, smartmontools
-, binutils, tree, upower, pciutils
-, withRecommendedDisplayInformationPrograms ? withRecommends, mesa-demos, xorg
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  perl,
+  perlPackages,
+  makeWrapper,
+  ps,
+  dnsutils, # dig is recommended for multiple categories
+  withRecommends ? false, # Install (almost) all recommended tools (see --recommends)
+  withRecommendedSystemPrograms ? withRecommends,
+  util-linuxMinimal,
+  dmidecode,
+  file,
+  hddtemp,
+  iproute2,
+  ipmitool,
+  usbutils,
+  kmod,
+  lm_sensors,
+  smartmontools,
+  binutils,
+  tree,
+  upower,
+  pciutils,
+  withRecommendedDisplayInformationPrograms ? withRecommends,
+  mesa-demos,
+  xorg,
 }:
 
 let
-  prefixPath = programs:
-    "--prefix PATH ':' '${lib.makeBinPath programs}'";
+  prefixPath = programs: "--prefix PATH ':' '${lib.makeBinPath programs}'";
   recommendedSystemPrograms = lib.optionals withRecommendedSystemPrograms [
-    util-linuxMinimal dmidecode file hddtemp iproute2 ipmitool usbutils kmod
-    lm_sensors smartmontools binutils tree upower pciutils
+    util-linuxMinimal
+    dmidecode
+    file
+    hddtemp
+    iproute2
+    ipmitool
+    usbutils
+    kmod
+    lm_sensors
+    smartmontools
+    binutils
+    tree
+    upower
+    pciutils
   ];
-  recommendedDisplayInformationPrograms = lib.optionals
-    withRecommendedDisplayInformationPrograms
-    ([ mesa-demos ] ++ (with xorg; [ xdpyinfo xprop xrandr ]));
-  programs = [ ps dnsutils ] # Core programs
-    ++ recommendedSystemPrograms
-    ++ recommendedDisplayInformationPrograms;
-in stdenv.mkDerivation rec {
+  recommendedDisplayInformationPrograms = lib.optionals withRecommendedDisplayInformationPrograms (
+    [ mesa-demos ]
+    ++ (with xorg; [
+      xdpyinfo
+      xprop
+      xrandr
+    ])
+  );
+  programs =
+    # Core programs
+    [
+      ps
+      dnsutils
+    ] ++ recommendedSystemPrograms ++ recommendedDisplayInformationPrograms;
+in
+stdenv.mkDerivation rec {
   pname = "inxi";
   version = "3.3.35-1";
 
