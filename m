From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrlicht: 1.8.4 -> 1.8.5
Date: Thu, 20 Jun 2024 00:39:31 +0000
Message-ID: <321139.patch.49dd50f00466@nixpkgs.nixlore.dev>
In-Reply-To: <321139@nixpkgs.nixlore.dev>
References: <321139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321139/commits/49dd50f0046617341676062b28bb8b5912873d24
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/irrlicht/common.nix | 4 ++--
 pkgs/development/libraries/irrlicht/mac.nix    | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/irrlicht/common.nix b/pkgs/development/libraries/irrlicht/common.nix
index f330c30fda11..becfde842993 100644
--- a/pkgs/development/libraries/irrlicht/common.nix
+++ b/pkgs/development/libraries/irrlicht/common.nix
@@ -2,10 +2,10 @@
 
 rec {
   pname = "irrlicht";
-  version = "1.8.4";
+  version = "1.8.5";
 
   src = fetchzip {
     url = "mirror://sourceforge/irrlicht/${pname}-${version}.zip";
-    sha256 = "02sq067fn4xpf0lcyb4vqxmm43qg2nxx770bgrl799yymqbvih5f";
+    hash = "sha256-cTkzxquMLl84/cSDZnSSQsmXRX/htV8M5NUTbnQuHoM=";
   };
 }
diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
index b3ef27e38774..2562d3366886 100644
--- a/pkgs/development/libraries/irrlicht/mac.nix
+++ b/pkgs/development/libraries/irrlicht/mac.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.zlib;
     description = "Open source high performance realtime 3D engine written in C++";
     platforms = lib.platforms.darwin;
+    broken = lib.platforms.darwin;
   };
 }
