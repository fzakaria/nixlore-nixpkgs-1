From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renpy: 8.3.4.24120703 -> 8.3.6.25022803
Date: Fri, 14 Mar 2025 11:30:29 +0000
Message-ID: <389777.patch.286f6dc349e6@nixpkgs.nixlore.dev>
In-Reply-To: <389777@nixpkgs.nixlore.dev>
References: <389777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389777/commits/286f6dc349e6d584b80e764f6c319ee8d2d1c57d
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpy/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index a5c0aa7ea091..6b74d180768f 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -12,7 +12,7 @@
   makeWrapper,
   nix-update-script,
   pkg-config,
-  python311,
+  python3Full,
   SDL2,
   stdenv,
   versionCheckHook,
@@ -21,25 +21,23 @@
 }:
 
 let
-  python = python311;
+  python = python3Full;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renpy";
-  version = "8.3.4.24120703";
+  version = "8.3.6.25022803";
 
   src = fetchFromGitHub {
     owner = "renpy";
     repo = "renpy";
     tag = finalAttrs.version;
-    hash = "sha256-9f1ptw+6OQ2rMytwPZPtUd+K/ihnVKHUiELs22iTTqE=";
+    hash = "sha256-ibWbYf+e8PZ8ZxLHVPLzHBS0qf+eLzJasJJFHxXlCfk=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     pkg-config
-    # Ren'Py currently does not compile on Cython 3.x.
-    # See https://github.com/renpy/renpy/issues/5359
-    python.pkgs.cython_0
+    python.pkgs.cython
     python.pkgs.setuptools
   ];
 
@@ -120,7 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  env.NIX_CFLAGS_COMPILE = "-I${python.pkgs.pygame-sdl2}/include/${python.libPrefix}";
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${python.pkgs.pygame-sdl2}/include";
+  };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
