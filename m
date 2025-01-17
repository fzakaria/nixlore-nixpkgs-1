From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601
Date: Fri, 17 Jan 2025 21:10:13 +0000
Message-ID: <374642.patch.4394fda206a2@nixpkgs.nixlore.dev>
In-Reply-To: <374642@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642/commits/4394fda206a29530d2dd94ad680a2ed43c8fb62c
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygame-sdl2/default.nix    | 39 +++++++------------
 1 file changed, 15 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
index 43ce26585f30..67affee61c65 100644
--- a/pkgs/development/python-modules/pygame-sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame-sdl2/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchurl,
-  isPy27,
+  fetchFromGitHub,
   renpy,
   cython_0,
   SDL2,
@@ -13,32 +12,19 @@
   libpng,
   setuptools,
 }:
-let
-  pname = "pygame-sdl2";
-  version = "2.1.0";
-  renpy_version = renpy.base_version;
-in
 
-buildPythonPackage {
-  inherit pname version;
-  name = "${pname}-${version}-${renpy_version}";
+buildPythonPackage rec {
+  pname = "pygame-sdl2";
+  version = "8.3.1.24090601";
   pyproject = true;
 
-  src = fetchurl {
-    url = "https://www.renpy.org/dl/${renpy_version}/pygame_sdl2-${version}+renpy${renpy_version}.tar.gz";
-    hash = "sha256-bcTrdXWLTCnZQ/fP5crKIPoqJiyz+o6s0PzRChV7TQE=";
+  src = fetchFromGitHub {
+    owner = "renpy";
+    repo = "pygame_sdl2";
+    tag = "renpy-${version}";
+    hash = "sha256-0itOmDScM+4HmWTpjkln56pv+yXDPB1KIDbE6ub2Tls=";
   };
 
-  # force rebuild of headers needed for install
-  prePatch = ''
-    rm -rf gen gen3
-  '';
-
-  # Remove build tag which produces invaild version
-  postPatch = ''
-    sed -i '2d' setup.cfg
-  '';
-
   nativeBuildInputs = [
     SDL2.dev
     cython_0
@@ -54,7 +40,12 @@ buildPythonPackage {
     libpng
   ];
 
-  doCheck = isPy27; # python3 tests are non-functional
+  doCheck = true;
+
+  preBuild = ''
+    sed -i "s/2.1.0/${version}/" setup.py
+    sed -i "s/2, 1, 0/$(echo ${version} | sed 's/\./,\ /g')/g" src/pygame_sdl2/version.py
+  '';
 
   meta = {
     description = "Reimplementation of parts of pygame API using SDL2";
