From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] optar: fix build with gcc14
Date: Thu, 02 Jan 2025 14:51:12 +0000
Message-ID: <370260.patch.33d9405f9d42@nixpkgs.nixlore.dev>
In-Reply-To: <370260@nixpkgs.nixlore.dev>
References: <370260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370260/commits/33d9405f9d421792d1ded0542b04eacc1a35d466
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optar/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/optar/package.nix b/pkgs/by-name/op/optar/package.nix
index 0e43288016fd..e0356b7933e8 100644
--- a/pkgs/by-name/op/optar/package.nix
+++ b/pkgs/by-name/op/optar/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://ronja.twibright.com/optar.tgz";
-    sha256 = "10lr31k3xfcpa6vxkbl3abph7j3gks2210489khnnzmhmfdnm1a4";
+    hash = "sha256-RIVqm6uwfmvhTIiAIISeb8gD71KDrtm3UZe5PmYYmYI=";
   };
 
   buildInputs = [ libpng ];
@@ -31,11 +31,17 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
   '';
 
+  # gcc14 is more strict
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-int"
+  ];
+
   meta = with lib; {
     description = "OPTical ARchiver - it's a codec for encoding data on paper";
     homepage = "http://ronja.twibright.com/optar/";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ peterhoeg ];
     platforms = with platforms; linux; # possibly others, but only tested on Linux
+    mainProgram = "optar";
   };
 }
