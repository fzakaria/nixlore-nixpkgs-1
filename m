From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pygame-sdl2: 8.3.1.24090601 -> 8.3.5.25022704
Date: Fri, 14 Mar 2025 11:30:28 +0000
Message-ID: <389777.patch.8b553f3ecc15@nixpkgs.nixlore.dev>
In-Reply-To: <389777@nixpkgs.nixlore.dev>
References: <389777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389777/commits/8b553f3ecc15f1a3622b594e824095e5cc5ec9ab
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygame-sdl2/default.nix    | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
index e8bea65a499f..fb558f881fba 100644
--- a/pkgs/development/python-modules/pygame-sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame-sdl2/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  cython_0,
+  cython,
   fetchFromGitHub,
   lib,
   libjpeg,
@@ -15,18 +15,18 @@
 
 buildPythonPackage rec {
   pname = "pygame-sdl2";
-  version = "8.3.1.24090601";
+  version = "8.3.5.25022704";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "renpy";
     repo = "pygame_sdl2";
     tag = "renpy-${version}";
-    hash = "sha256-0itOmDScM+4HmWTpjkln56pv+yXDPB1KIDbE6ub2Tls=";
+    hash = "sha256-MA6c29UbZIBCIxUDfSiqxgdhrd9Ys5Yf/zKeXvI1iJ0=";
   };
 
   build-system = [
-    cython_0
+    cython
     SDL2
     setuptools
   ];
@@ -42,11 +42,20 @@ buildPythonPackage rec {
 
   doCheck = true;
 
-  preBuild = ''
-    substituteInPlace setup.py --replace-fail "2.1.0" "${version}"
-    substituteInPlace src/pygame_sdl2/version.py --replace-fail "2, 1, 0" "${
+  postUnpack = ''
+    substituteInPlace source/setup.py --replace-fail "2.1.0" "${version}"
+    substituteInPlace source/src/pygame_sdl2/version.py --replace-fail "2, 1, 0" "${
       builtins.replaceStrings [ "." ] [ ", " ] version
     }"
+
+    headers=$(mktemp -d)
+    substituteInPlace source/setup.py --replace-fail \
+      "pathlib.Path(sysconfig.get_paths()['include']) / \"pygame_sdl2\"" \
+      "pathlib.Path(\"$headers\")"
+  '';
+
+  postInstall = ''
+    install -Dm644 $headers/* -t $out/include/pygame_sdl2
   '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=renpy-(.*)" ]; };
