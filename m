From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.napari-svg: 0.1.10 -> 0.2.1
Date: Sun, 16 Feb 2025 10:50:49 +0000
Message-ID: <382536.patch.d6e2920b73cb@nixpkgs.nixlore.dev>
In-Reply-To: <382536@nixpkgs.nixlore.dev>
References: <382536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382536/commits/d6e2920b73cb5662d66c4c0e66db3411bf423465
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/napari/napari-svg/compare/refs/tags/v0.1.10...v0.2.1

Changelog: https://github.com/napari/napari-svg/releases/tag/v0.2.1
---
 .../python-modules/napari-svg/default.nix     | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/napari-svg/default.nix b/pkgs/development/python-modules/napari-svg/default.nix
index af15f509cc93..8f3a0310da73 100644
--- a/pkgs/development/python-modules/napari-svg/default.nix
+++ b/pkgs/development/python-modules/napari-svg/default.nix
@@ -2,31 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
   imageio,
   napari-plugin-engine,
   numpy,
-  pythonOlder,
-  setuptools-scm,
   vispy,
 }:
 
 buildPythonPackage rec {
   pname = "napari-svg";
-  version = "0.1.10";
+  version = "0.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari-svg";
     tag = "v${version}";
-    hash = "sha256-ywN9lUwBFW8zP7ivP7MNTYFbTCcmaZxAuKr056uY68Q=";
+    hash = "sha256-m3lm+jXUuGr9WCxzo7VyZNcKadLPX2VrCC9obiSvreQ=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     imageio
     napari-plugin-engine
     numpy
@@ -36,11 +37,11 @@ buildPythonPackage rec {
   # Circular dependency: napari
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Plugin for writing svg files from napari";
     homepage = "https://github.com/napari/napari-svg";
     changelog = "https://github.com/napari/napari-svg/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ SomeoneSerge ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
   };
 }
