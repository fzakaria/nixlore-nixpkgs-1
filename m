From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mapproxy: nixfmt-rfc-style
Date: Sun, 01 Sep 2024 04:45:31 +0000
Message-ID: <338741.patch.a5b7de6f2f42@nixpkgs.nixlore.dev>
In-Reply-To: <338741@nixpkgs.nixlore.dev>
References: <338741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338741/commits/a5b7de6f2f42080a2b9fd4cdd2437ded7cef617e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
index 454e9329819a..f3d01c508577 100644
--- a/pkgs/by-name/ma/mapproxy/package.nix
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -1,15 +1,16 @@
-{ lib
-, python3
-, fetchPypi
+{
+  lib,
+  python3,
+  fetchPypi,
 }:
 
 with python3.pkgs;
 buildPythonApplication rec {
-  pname = "MapProxy";
+  pname = "mapproxy";
   version = "3.0.1";
   src = fetchPypi {
-  inherit pname version;
-  hash = "sha256-2So0e5VDWde33bNksdhzdaiOp4XkHcyULeBifV5OtKM=";
+    inherit pname version;
+    hash = "sha256-2So0e5VDWde33bNksdhzdaiOp4XkHcyULeBifV5OtKM=";
   };
   prePatch = ''
     substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
@@ -34,9 +35,9 @@ buildPythonApplication rec {
   doCheck = false;
 
   meta = {
-  description = "Open source proxy for geospatial data";
-  homepage = "https://mapproxy.org/";
-  license = lib.licenses.asl20;
-  maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ rakesh4g ]);
+    description = "Open source proxy for geospatial data";
+    homepage = "https://mapproxy.org/";
+    license = lib.licenses.asl20;
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ rakesh4g ]);
   };
 }
