From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.labelbox: use opencv-python-headless
Date: Sun, 27 Oct 2024 17:31:25 +0000
Message-ID: <351712.patch.3c80dcf63a56@nixpkgs.nixlore.dev>
In-Reply-To: <351712@nixpkgs.nixlore.dev>
References: <351712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351712/commits/3c80dcf63a56f85c8ce88e7638d7f945af66dd9c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labelbox/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index 060b8d94441e..684880426f71 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -10,7 +10,7 @@
   nbconvert,
   nbformat,
   numpy,
-  opencv4,
+  opencv-python-headless,
   pillow,
   pydantic,
   pyproj,
@@ -47,8 +47,6 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "python-dateutil" ];
 
-  pythonRemoveDeps = [ "opencv-python-headless" ];
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -67,7 +65,7 @@ buildPythonPackage rec {
       shapely
       numpy
       pillow
-      opencv4
+      opencv-python-headless
       typeguard
       imagesize
       pyproj
