From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] tauon: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:12 +0000
Message-ID: <383991.patch.5917a5c72148@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/5917a5c72148401d019b010c9cac2a88bde5db43
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 56071dcbeb30..f8cbae0fe90a 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -47,11 +47,6 @@ python3Packages.buildPythonApplication rec {
   '';
 
   postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace-fail "pysdl2-dll # Don't rely on system SDL2 https://github.com/py-sdl/py-sdl2#requirements" "" \
-      --replace-fail "opencc;                      sys_platform != 'win32' # optional" "" \
-      --replace-fail 'tekore # optional' ""
-
     substituteInPlace src/tauon/__main__.py \
       --replace-fail 'install_mode = False' 'install_mode = True'
 
@@ -59,6 +54,12 @@ python3Packages.buildPythonApplication rec {
       --replace-fail 'base_path = Path(pctl.install_directory).parent.parent / "build"' 'base_path = Path("${placeholder "out"}/${python3Packages.python.sitePackages}")'
   '';
 
+  pythonRemoveDeps = [
+    "pysdl2-dll"
+    "opencc"
+    "tekore"
+  ];
+
   nativeBuildInputs = [
     pkg-config
     python3Packages.wrapPython
