From: "nyadiia" <nyadiia@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] squashme, 6.15 working. needs a compiler
Date: Wed, 03 Apr 2024 18:30:20 +0000
Message-ID: <301317.patch.7574e046e631@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/7574e046e631d2cf4b92f7c3a99393d6e82a82ef
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/default.nix | 11 ++++++-----
 pkgs/applications/editors/mplab-x/wrapper.nix |  4 ++--
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/mplab-x/default.nix b/pkgs/applications/editors/mplab-x/default.nix
index d78d8ac3df6d..6e7fba4e6a27 100644
--- a/pkgs/applications/editors/mplab-x/default.nix
+++ b/pkgs/applications/editors/mplab-x/default.nix
@@ -8,13 +8,14 @@ let
 
 in stdenvNoCC.mkDerivation rec {
   pname = "mplab-x-unwrapped";
-  version = "6.20";
+  version = "6.15";
 
   src = fetchurl {
     url =
       "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/MPLABX-v${version}-linux-installer.tar";
-    hash = "sha256-zs77CsuKFUCGYwUiv4ZZLm8HZLskxm3zP8HoGMUHdWA=";
-
+    # hash = "sha256-zs77CsuKFUCGYwUiv4ZZLm8HZLskxm3zP8HoGMUHdWA=";
+    # hash = "sha256-6628a28ee082e1c39f27931d30367e2f2500cea2090cb4cdf779caa19b694c61";
+    hash = "md5-0qbJdKBZezdzTtoOeVKumA==";
     # The Microchip server requires this Referer to allow the download.
     curlOptsList = [
       "--referer"
@@ -49,7 +50,7 @@ in stdenvNoCC.mkDerivation rec {
       --setenv HOME /tmp/home \
       -- /bin/fakeroot /installer --mode unattended
 
-    rm -r chroot/opt/microchip/mplabx/v6.20/sys
+    # rm -r chroot/opt/microchip/mplabx/v${version}/sys
 
     runHook postBuild
   '';
@@ -74,7 +75,7 @@ in stdenvNoCC.mkDerivation rec {
     description =
       "An expandable, highly configurable software program that incorporates powerful tools to help you discover, configure, develop, debug and qualify embedded designs for most of Microchip's microcontrollers and digital signal controllers.";
     license = licenses.unfree;
-    maintainers = with maintainers; [ remexre ];
+    maintainers = with maintainers; [ remexre nyadiia ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/applications/editors/mplab-x/wrapper.nix b/pkgs/applications/editors/mplab-x/wrapper.nix
index 338877882f09..54e9cf02cb69 100644
--- a/pkgs/applications/editors/mplab-x/wrapper.nix
+++ b/pkgs/applications/editors/mplab-x/wrapper.nix
@@ -56,8 +56,8 @@ let
       # Chroot into the new rootfs and launch the IDE.
       export LD_LIBRARY_PATH="/lib''${LD_LIBRARY_PATH:+:}''${LD_LIBRARY_PATH:-}"
       chroot "$rt/newroot" execline-cd "$(pwd)" \
-        ${mplab-x-unwrapped}/opt/microchip/mplabx/v6.20/mplab_platform/bin/mplab_ide \
-        --jdkhome ${jdk8}
+        ${mplab-x-unwrapped}/opt/microchip/mplabx/v${mplab-x-unwrapped.version}/mplab_platform/bin/mplab_ide \
+        # --jdkhome ${jdk8}
     '';
 
     inherit (mplab-x-unwrapped) meta;
