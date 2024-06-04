From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tile38: migrate to by-name
Date: Tue, 04 Jun 2024 17:19:40 +0000
Message-ID: <317246.patch.a062b23ad1c2@nixpkgs.nixlore.dev>
In-Reply-To: <317246@nixpkgs.nixlore.dev>
References: <317246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317246/commits/a062b23ad1c276bfd86312146df92919a05d66c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tile38/package.nix         | 30 ++++++++++++++++++++++
 pkgs/servers/geospatial/tile38/default.nix | 30 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/ti/tile38/package.nix
 delete mode 100644 pkgs/servers/geospatial/tile38/default.nix

diff --git a/pkgs/by-name/ti/tile38/package.nix b/pkgs/by-name/ti/tile38/package.nix
new file mode 100644
index 000000000000..53f9baafc082
--- /dev/null
+++ b/pkgs/by-name/ti/tile38/package.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "tile38";
+  version = "1.33.0";
+
+  src = fetchFromGitHub {
+    owner = "tidwall";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-07Yp64JaIyKD4WrwUKOIupin8tdN2iL72Yf6l5PSIg0=";
+  };
+
+  vendorHash = "sha256-nnamNwowRPWQBKUMg800bFgijv8iHbdh/wUwTfX0NcY=";
+
+  subPackages = [ "cmd/tile38-cli" "cmd/tile38-server" ];
+
+  ldflags = [ "-s" "-w" "-X github.com/tidwall/tile38/core.Version=${version}" ];
+
+  meta = with lib; {
+    description = "Real-time Geospatial and Geofencing";
+    longDescription = ''
+      Tile38 is an in-memory geolocation data store, spatial index, and realtime geofence.
+      It supports a variety of object types including lat/lon points, bounding boxes, XYZ tiles, Geohashes, and GeoJSON.
+    '';
+    homepage = "https://tile38.com/";
+    license = licenses.mit;
+    maintainers = teams.geospatial.members;
+  };
+}
diff --git a/pkgs/servers/geospatial/tile38/default.nix b/pkgs/servers/geospatial/tile38/default.nix
deleted file mode 100644
index 53f9baafc082..000000000000
--- a/pkgs/servers/geospatial/tile38/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "tile38";
-  version = "1.33.0";
-
-  src = fetchFromGitHub {
-    owner = "tidwall";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-07Yp64JaIyKD4WrwUKOIupin8tdN2iL72Yf6l5PSIg0=";
-  };
-
-  vendorHash = "sha256-nnamNwowRPWQBKUMg800bFgijv8iHbdh/wUwTfX0NcY=";
-
-  subPackages = [ "cmd/tile38-cli" "cmd/tile38-server" ];
-
-  ldflags = [ "-s" "-w" "-X github.com/tidwall/tile38/core.Version=${version}" ];
-
-  meta = with lib; {
-    description = "Real-time Geospatial and Geofencing";
-    longDescription = ''
-      Tile38 is an in-memory geolocation data store, spatial index, and realtime geofence.
-      It supports a variety of object types including lat/lon points, bounding boxes, XYZ tiles, Geohashes, and GeoJSON.
-    '';
-    homepage = "https://tile38.com/";
-    license = licenses.mit;
-    maintainers = teams.geospatial.members;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9f0fb9cc21a..e7da2bb15a54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26765,8 +26765,6 @@ with pkgs;
 
   pg_tileserv = callPackage ../servers/geospatial/pg_tileserv { };
 
-  tile38 = callPackage ../servers/geospatial/tile38 { };
-
   ### OS-SPECIFIC
 
   airbuddy = callPackage ../os-specific/darwin/airbuddy { };
