From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-geoip: 202403140037 -> 202501160051
Date: Wed, 15 Jan 2025 18:20:38 +0000
Message-ID: <374118.patch.f1d2f766844c@nixpkgs.nixlore.dev>
In-Reply-To: <374118@nixpkgs.nixlore.dev>
References: <374118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374118/commits/f1d2f766844c65dead454a55ce443dd244061ea1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-geoip/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-geoip/package.nix b/pkgs/by-name/v2/v2ray-geoip/package.nix
index 8c17c7395b98..249fe0e26581 100644
--- a/pkgs/by-name/v2/v2ray-geoip/package.nix
+++ b/pkgs/by-name/v2/v2ray-geoip/package.nix
@@ -11,22 +11,22 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-geoip";
-    version = "202403140037";
+    version = "202501160051";
 
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "geoip";
-      rev = version;
-      hash = "sha256-nqobjgeDvD5RYvCVVd14XC/tb/+SVfvdQUFZ3gfeDrI=";
+      tag = version;
+      hash = "sha256-WSi7xsjKqQT37lzkOY1WZwvx5RXNKO3aMwnMiMBwMdA=";
     };
 
-    vendorHash = "sha256-cuKcrYAzjIt6Z4wYg5R6JeL413NDwTub2fZndXEKdTo=";
+    vendorHash = "sha256-nvJsifXF6u3eWqd9X0kGZxASEs/LX2dQraZAwgnw060=";
 
-    meta = with lib; {
+    meta = {
       description = "GeoIP for V2Ray";
       homepage = "https://github.com/v2fly/geoip";
-      license = licenses.cc-by-sa-40;
-      maintainers = with maintainers; [ nickcao ];
+      license = lib.licenses.cc-by-sa-40;
+      maintainers = with lib.maintainers; [ nickcao ];
     };
   };
   input = {
@@ -37,6 +37,7 @@ let
     };
   };
 in
+
 stdenvNoCC.mkDerivation {
   inherit (generator) pname src;
   inherit (dbip-country-lite) version;
@@ -52,13 +53,17 @@ stdenvNoCC.mkDerivation {
 
   buildPhase = ''
     runHook preBuild
+
     ${generator}/bin/geoip
+
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 -t "$out/share/v2ray" output/dat/{cn,geoip-only-cn-private,geoip,private}.dat
+
+    install -Dm444 -t "$out/share/v2ray" output/{cn,geoip-only-cn-private,geoip,private}.dat
+
     runHook postInstall
   '';
 
