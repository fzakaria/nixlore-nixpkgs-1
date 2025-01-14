From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.contourpy: fix cross build
Date: Tue, 14 Jan 2025 04:40:18 +0000
Message-ID: <373628.patch.8adce9464c73@nixpkgs.nixlore.dev>
In-Reply-To: <373628@nixpkgs.nixlore.dev>
References: <373628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373628/commits/8adce9464c731d751863855c214ce5cd6617fbe7
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nuke-refs was used incorrectly
---
 pkgs/development/python-modules/contourpy/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
index 1758da63ed20..060c3b570f7d 100644
--- a/pkgs/development/python-modules/contourpy/default.nix
+++ b/pkgs/development/python-modules/contourpy/default.nix
@@ -1,11 +1,9 @@
 {
   lib,
-  buildPackages,
   buildPythonPackage,
   fetchFromGitHub,
   python,
   pythonOlder,
-  python3,
 
   # build
   meson,
@@ -90,8 +88,7 @@ let
 
     # remove references to buildPackages.python3, which is not allowed for cross builds.
     preFixup = ''
-      nuke-refs -e "${buildPackages.python3}" \
-        $out/${python3.sitePackages}/contourpy/util/{_build_config.py,__pycache__/_build_config.*}
+      nuke-refs $out/${python.sitePackages}/contourpy/util/{_build_config.py,__pycache__/_build_config.*}
     '';
 
     meta = with lib; {
