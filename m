From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mapproxy: migrate to by-name
Date: Sun, 01 Sep 2024 04:45:29 +0000
Message-ID: <338741.patch.88bee160aa5a@nixpkgs.nixlore.dev>
In-Reply-To: <338741@nixpkgs.nixlore.dev>
References: <338741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338741/commits/88bee160aa5a026ae384e94e10f551afa41765ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix         | 41 ++++++++++++++++++++
 pkgs/servers/geospatial/mapproxy/default.nix | 41 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ma/mapproxy/package.nix
 delete mode 100644 pkgs/servers/geospatial/mapproxy/default.nix

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
new file mode 100644
index 000000000000..ccd193453093
--- /dev/null
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+with python3.pkgs;
+buildPythonApplication rec {
+  pname = "MapProxy";
+  version = "3.0.1";
+  src = fetchPypi {
+  inherit pname version;
+  hash = "sha256-2So0e5VDWde33bNksdhzdaiOp4XkHcyULeBifV5OtKM=";
+  };
+  prePatch = ''
+    substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
+  '';
+  propagatedBuildInputs = [
+    boto3 # needed for caches service
+    pillow
+    pyyaml
+    pyproj
+    shapely
+    gdal
+    lxml
+    setuptools
+  ];
+  # Tests are disabled:
+  # 1) Dependency list is huge.
+  #    https://github.com/mapproxy/mapproxy/blob/master/requirements-tests.txt
+  #
+  # 2) There are security issues with package Riak
+  #    https://github.com/NixOS/nixpkgs/issues/33876
+  #    https://github.com/NixOS/nixpkgs/pull/56480
+  doCheck = false;
+  meta = with lib; {
+  description = "Open source proxy for geospatial data";
+  homepage = "https://mapproxy.org/";
+  license = licenses.asl20;
+  maintainers = with maintainers; [ rakesh4g ];
+  };
+}
diff --git a/pkgs/servers/geospatial/mapproxy/default.nix b/pkgs/servers/geospatial/mapproxy/default.nix
deleted file mode 100644
index ccd193453093..000000000000
--- a/pkgs/servers/geospatial/mapproxy/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, python3
-, fetchPypi
-}:
-
-with python3.pkgs;
-buildPythonApplication rec {
-  pname = "MapProxy";
-  version = "3.0.1";
-  src = fetchPypi {
-  inherit pname version;
-  hash = "sha256-2So0e5VDWde33bNksdhzdaiOp4XkHcyULeBifV5OtKM=";
-  };
-  prePatch = ''
-    substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
-  '';
-  propagatedBuildInputs = [
-    boto3 # needed for caches service
-    pillow
-    pyyaml
-    pyproj
-    shapely
-    gdal
-    lxml
-    setuptools
-  ];
-  # Tests are disabled:
-  # 1) Dependency list is huge.
-  #    https://github.com/mapproxy/mapproxy/blob/master/requirements-tests.txt
-  #
-  # 2) There are security issues with package Riak
-  #    https://github.com/NixOS/nixpkgs/issues/33876
-  #    https://github.com/NixOS/nixpkgs/pull/56480
-  doCheck = false;
-  meta = with lib; {
-  description = "Open source proxy for geospatial data";
-  homepage = "https://mapproxy.org/";
-  license = licenses.asl20;
-  maintainers = with maintainers; [ rakesh4g ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b005d902b096..d8c4ad01484d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25976,8 +25976,6 @@ with pkgs;
 
   fit-trackee = callPackage ../servers/geospatial/fit-trackee { };
 
-  mapproxy = callPackage ../servers/geospatial/mapproxy { };
-
   martin = callPackage ../servers/geospatial/martin {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
