From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/71] openmvs: boost comes with ZSTD from 1.69
Date: Tue, 23 Apr 2024 03:54:50 +0000
Message-ID: <306172.patch.82135950c979@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/82135950c979a6cd4488de740233ff94e2ada5a2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/openmvs/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index 57c4367d2a82..607888a524b4 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -17,14 +17,7 @@
 , pkg-config
 , stdenv
 , vcg
-, zstd
 }:
-
-let
-  boostWithZstd = boost.overrideAttrs (old: {
-    buildInputs = old.buildInputs ++ [ zstd ];
-  });
-in
 stdenv.mkDerivation rec {
   version = "2.2.0";
   pname = "openmvs";
@@ -41,7 +34,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = lib.optional (!stdenv.isx86_64) "-DOpenMVS_USE_SSE=OFF";
 
   buildInputs = [
-    boostWithZstd
+    boost
     breakpad
     ceres-solver
     cgal
