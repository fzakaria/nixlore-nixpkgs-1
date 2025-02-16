From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.owslib: 3.32.0 -> 3.32.1
Date: Sun, 16 Feb 2025 21:16:37 +0000
Message-ID: <382661.patch.220ccaf34801@nixpkgs.nixlore.dev>
In-Reply-To: <382661@nixpkgs.nixlore.dev>
References: <382661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382661/commits/220ccaf34801a29626352abd7fd370f36700240d
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/owslib/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 0f0ea8c546e1..f0009dc378f7 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "owslib";
-  version = "0.32.0";
+  version = "0.32.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -23,12 +23,13 @@ buildPythonPackage rec {
     owner = "geopython";
     repo = "OWSLib";
     tag = version;
-    hash = "sha256-q2O9FNBszNWfL1ekcohSd1RbdLFu8c+zxi+UFeQ7/mk=";
+    hash = "sha256-yQ/QDTTZLgBoTpa+ssvVPvDotBo6HXMvM2ZgTtbzOcA=";
   };
 
   postPatch = ''
     substituteInPlace tox.ini \
-      --replace-fail " --doctest-modules --doctest-glob 'tests/**/*.txt'" ""
+      --replace-fail "--doctest-modules" "" \
+      --replace-fail "--doctest-glob='tests/**/*.txt'" ""
   '';
 
   build-system = [ setuptools ];
@@ -65,7 +66,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Client for Open Geospatial Consortium web service interface standards";
     homepage = "https://www.osgeo.org/projects/owslib/";
-    changelog = "https://github.com/geopython/OWSLib/releases/tag/${version}";
+    changelog = "https://github.com/geopython/OWSLib/releases/tag/${src.tag}";
     license = licenses.bsd3;
     maintainers = teams.geospatial.members;
   };
