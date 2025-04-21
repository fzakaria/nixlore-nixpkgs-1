From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mprime: actually enable parallel building
Date: Mon, 21 Apr 2025 20:31:41 +0000
Message-ID: <400625.patch.0f0c8df01c0b@nixpkgs.nixlore.dev>
In-Reply-To: <400625@nixpkgs.nixlore.dev>
References: <400625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400625/commits/0f0c8df01c0b5cae1a0e447ebe77b9073e56adab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom buildPhase did not propagate NIX_BUILD_CORES
---
 pkgs/by-name/mp/mprime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
index e08e3ac33e63..eb840174d834 100644
--- a/pkgs/by-name/mp/mprime/package.nix
+++ b/pkgs/by-name/mp/mprime/package.nix
@@ -72,8 +72,8 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
 
   buildPhase = ''
-    make -C gwnum -f ${gwnum}
-    make -C ${srcDir}
+    make -C gwnum -f ${gwnum} ''${enableParallelBuilding:+-j$NIX_BUILD_CORES}
+    make -C ${srcDir} ''${enableParallelBuilding:+-j$NIX_BUILD_CORES}
   '';
 
   installPhase = ''
