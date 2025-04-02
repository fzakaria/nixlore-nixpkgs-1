From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tile38: modernize
Date: Wed, 02 Apr 2025 02:19:11 +0000
Message-ID: <395357.patch.673d37294a58@nixpkgs.nixlore.dev>
In-Reply-To: <395357@nixpkgs.nixlore.dev>
References: <395357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395357/commits/673d37294a58525b8ac33183420ecc684c20bc96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tile38/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tile38/package.nix b/pkgs/by-name/ti/tile38/package.nix
index 96662e04b020..292199c15153 100644
--- a/pkgs/by-name/ti/tile38/package.nix
+++ b/pkgs/by-name/ti/tile38/package.nix
@@ -10,8 +10,8 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "tidwall";
-    repo = pname;
-    rev = version;
+    repo = "tile38";
+    tag = version;
     hash = "sha256-F6mSIKivRkqbuixWyl9EmUskHsiQyzNrEt1ONvDVKrg=";
   };
 
@@ -28,14 +28,14 @@ buildGoModule rec {
     "-X github.com/tidwall/tile38/core.Version=${version}"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Real-time Geospatial and Geofencing";
     longDescription = ''
       Tile38 is an in-memory geolocation data store, spatial index, and realtime geofence.
       It supports a variety of object types including lat/lon points, bounding boxes, XYZ tiles, Geohashes, and GeoJSON.
     '';
     homepage = "https://tile38.com/";
-    license = licenses.mit;
-    maintainers = teams.geospatial.members;
+    license = lib.licenses.mit;
+    maintainers = lib.teams.geospatial.members;
   };
 }
