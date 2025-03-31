From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wip
Date: Mon, 31 Mar 2025 13:03:44 +0000
Message-ID: <394916.patch.6097593ff3d5@nixpkgs.nixlore.dev>
In-Reply-To: <394916@nixpkgs.nixlore.dev>
References: <394916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394916/commits/6097593ff3d599398e0f7030adcacc12f6b2001d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ray/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index f996a7a9e434..0106220c8f7a 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -27,7 +27,7 @@
   # client
   grpcio,
   # cpp
-  ray-cpp,
+  # ray-cpp,
   # data
   fsspec,
   numpy,
@@ -69,7 +69,8 @@
 }:
 
 let
-  pname = "ray" + lib.optionalString cpp "-cpp";
+  pname = "ray";
+  # pname = "ray" + lib.optionalString cpp "-cpp";
   version = "2.44.0";
 in
 buildPythonPackage rec {
@@ -147,7 +148,8 @@ buildPythonPackage rec {
         .${pname};
     in
     fetchPypi {
-      pname = "ray" + lib.optionalString cpp "_cpp";
+      # pname = "ray" + lib.optionalString cpp "_cpp";
+      pname = "ray";
       inherit version format;
       dist = pyShortVersion;
       python = pyShortVersion;
@@ -182,7 +184,7 @@ buildPythonPackage rec {
       cupy
     ];
     client = [ grpcio ];
-    cpp = [ ray-cpp ];
+    # cpp = [ ray-cpp ];
     data = [
       fsspec
       numpy
@@ -245,14 +247,15 @@ buildPythonPackage rec {
     ];
   };
 
-  postInstall = lib.optionalString (!cpp) ''
+  # postInstall = lib.optionalString (!cpp) ''
+  postInstall = ''
     chmod +x $out/${python.sitePackages}/ray/core/src/ray/{gcs/gcs_server,raylet/raylet}
   '';
 
   pythonImportsCheck = [ "ray" ];
 
   passthru.tests = {
-    inherit ray-cpp;
+    # inherit ray-cpp;
   };
 
   meta = {
