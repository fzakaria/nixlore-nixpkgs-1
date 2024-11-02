From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] distrho: remove nested `with lib;` from meta, turn the longDescription into a markdown list, and use the new style for the platform
Date: Sat, 02 Nov 2024 16:26:32 +0000
Message-ID: <353163.patch.863a15c6c9fc@nixpkgs.nixlore.dev>
In-Reply-To: <353163@nixpkgs.nixlore.dev>
References: <353163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353163/commits/863a15c6c9fca9ec68619366762b8d6ab7871707
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/di/distrho-ports/package.nix | 74 +++++++++++------------
 1 file changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index 3c007ca05335..4ba3a9c9fb3d 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -57,47 +57,47 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "http://distrho.sourceforge.net/ports";
     description = "Linux audio plugins and LV2 ports";
     longDescription = ''
       Includes:
-        arctican-function
-        arctican-pilgrim
-        dexed
-        drowaudio-distortion
-        drowaudio-distortionshaper
-        drowaudio-flanger
-        drowaudio-reverb
-        drowaudio-tremolo
-        drumsynth
-        easySSP
-        eqinox
-        HiReSam
-        juce-opl
-        klangfalter
-        LUFSMeter
-        LUFSMeter-Multi
-        luftikus
-        obxd
-        pitchedDelay
-        refine
-        stereosourceseparation
-        swankyamp
-        tal-dub-3
-        tal-filter
-        tal-filter-2
-        tal-noisemaker
-        tal-reverb
-        tal-reverb-2
-        tal-reverb-3
-        tal-vocoder-2
-        temper
-        vex
-        vitalium
-        wolpertinger
+      - arctican-function
+      - arctican-pilgrim
+      - dexed
+      - drowaudio-distortion
+      - drowaudio-distortionshaper
+      - drowaudio-flanger
+      - drowaudio-reverb
+      - drowaudio-tremolo
+      - drumsynth
+      - easySSP
+      - eqinox
+      - HiReSam
+      - juce-opl
+      - klangfalter
+      - LUFSMeter
+      - LUFSMeter-Multi
+      - luftikus
+      - obxd
+      - pitchedDelay
+      - refine
+      - stereosourceseparation
+      - swankyamp
+      - tal-dub-3
+      - tal-filter
+      - tal-filter-2
+      - tal-noisemaker
+      - tal-reverb
+      - tal-reverb-2
+      - tal-reverb-3
+      - tal-vocoder-2
+      - temper
+      - vex
+      - vitalium
+      - wolpertinger
     '';
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2Only
       gpl3Only
       gpl2Plus
@@ -106,6 +106,6 @@ stdenv.mkDerivation rec {
       mit
     ];
     maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isLinux lib.systems.inspect.patterns.isx86;
   };
 }
