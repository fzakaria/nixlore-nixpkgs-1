From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] golden-cheetah: add R
Date: Sun, 22 Dec 2024 15:01:43 +0000
Message-ID: <367387.patch.45dc2b179b14@nixpkgs.nixlore.dev>
In-Reply-To: <367387@nixpkgs.nixlore.dev>
References: <367387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367387/commits/45dc2b179b144ddb408022d5efa272df7ad025d6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/golden-cheetah/default.nix           | 31 ++++++++++---------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
index aced11cef618..32e484cc67a6 100644
--- a/pkgs/applications/misc/golden-cheetah/default.nix
+++ b/pkgs/applications/misc/golden-cheetah/default.nix
@@ -1,25 +1,27 @@
 {
   lib,
+
+  R,
+  bison,
+  blas,
   fetchFromGitHub,
-  nix-update-script,
+  flex,
+  gsl,
+  libusb-compat-0_1,
+  makeDesktopItem,
   mkDerivation,
+  nix-update-script,
+  qmake,
   qtbase,
-  qtsvg,
-  qtserialport,
-  qtwebengine,
+  qtcharts,
+  qtconnectivity,
   qtmultimedia,
+  qtserialport,
+  qtsvg,
   qttools,
-  qtconnectivity,
-  qtcharts,
-  libusb-compat-0_1,
-  gsl,
-  blas,
-  bison,
-  flex,
-  zlib,
-  qmake,
-  makeDesktopItem,
+  qtwebengine,
   wrapQtAppsHook,
+  zlib,
 }:
 
 let
@@ -45,6 +47,7 @@ mkDerivation rec {
   };
 
   buildInputs = [
+    R
     qtbase
     qtsvg
     qtserialport
