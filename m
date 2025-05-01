From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] edopro: Build & set up ocgcore from src as default core
Date: Thu, 01 May 2025 08:20:16 +0000
Message-ID: <403242.patch.2d25f3c84e65@nixpkgs.nixlore.dev>
In-Reply-To: <403242@nixpkgs.nixlore.dev>
References: <403242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403242/commits/2d25f3c84e65f21d767af344b2dfe3524ebfc7a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike last time, we still build edopro to look in downloaded script repos for updated ocgcores.
We just patch it so it can find & load the ocgcore from its release tag first, in case the
scripts download doesn't have a core.

(cherry picked from commit 318c38a04ab476db94904aeb1f8c70afe2410f24)
---
 pkgs/by-name/ed/edopro/deps.nix               |  2 +-
 .../ed/edopro/ocgcore-lua-symbols.patch       | 29 +++++++
 pkgs/by-name/ed/edopro/package.nix            | 77 +++++++++++++++++--
 pkgs/by-name/ed/edopro/update.py              |  2 +-
 4 files changed, 102 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ed/edopro/ocgcore-lua-symbols.patch

diff --git a/pkgs/by-name/ed/edopro/deps.nix b/pkgs/by-name/ed/edopro/deps.nix
index e45c21c0f662..0a6ac49aca3c 100644
--- a/pkgs/by-name/ed/edopro/deps.nix
+++ b/pkgs/by-name/ed/edopro/deps.nix
@@ -4,7 +4,7 @@
   assets-hash = "sha256-vZhkWJ1ZoNEwdc5kM1S0hyXnWmupiTOanCi9DCuqw/k=";
   edopro-version = "40.1.4";
   edopro-rev = "c713e23491a1e55c9d8e91257e5f2b5873696b9b";
-  edopro-hash = "sha256-mj0xEJsFcnY//za0uJosAPOPbU/jlduNX0YSNmvduLE=";
+  edopro-hash = "sha256-2E1cjG0FONu/fbr67/3qRCKQ1W/wPznClEWsMa1FAzo=";
   irrlicht-version = "1.9.0-unstable-2023-02-18";
   irrlicht-rev = "7edde28d4f8c0c3589934c398a3a441286bb7c22";
   irrlicht-hash = "sha256-Q2tNiYE/enZPqA5YhUe+Tkvmqtmmz2E0OqTRUDnt+UA=";
diff --git a/pkgs/by-name/ed/edopro/ocgcore-lua-symbols.patch b/pkgs/by-name/ed/edopro/ocgcore-lua-symbols.patch
new file mode 100644
index 000000000000..253051ebf0f7
--- /dev/null
+++ b/pkgs/by-name/ed/edopro/ocgcore-lua-symbols.patch
@@ -0,0 +1,29 @@
+From 41e750142b44465f3af197b7e2f0d6f54fc48c2d Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Mon, 21 Oct 2024 17:42:24 +0200
+Subject: [PATCH] Mark Lua symbols as C symbols
+
+Otherwise linking against our Lua built by a C-compiler fails due to the symbols being resolved as C++ symbols.
+---
+ interpreter.h | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/interpreter.h b/interpreter.h
+index 6c405a1..c471ecb 100644
+--- a/interpreter.h
++++ b/interpreter.h
+@@ -9,9 +9,11 @@
+ #define INTERPRETER_H_
+ 
+ // Due to longjmp behaviour, we must build Lua as C++ to avoid UB
++extern "C" {
+ #include <lua.h>
+ #include <lualib.h>
+ #include <lauxlib.h>
++}
+ 
+ #include "common.h"
+ #include <unordered_map>
+-- 
+2.44.1
+
diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index adf1c896b0d3..8e2084bb3d44 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -26,6 +26,7 @@
   libX11,
   libxkbcommon,
   libXxf86vm,
+  lua5_3,
   mono,
   nlohmann_json,
   openal,
@@ -56,6 +57,14 @@ let
   ];
 
   deps = import ./deps.nix;
+
+  edopro-src = fetchFromGitHub {
+    owner = "edo9300";
+    repo = "edopro";
+    rev = deps.edopro-rev;
+    fetchSubmodules = true;
+    hash = deps.edopro-hash;
+  };
 in
 let
   assets = fetchzip {
@@ -106,16 +115,67 @@ let
     };
   };
 
+  ocgcore = stdenv.mkDerivation {
+    pname = "ocgcore-edopro";
+    version = deps.edopro-version;
+
+    src = edopro-src;
+    sourceRoot = "${edopro-src.name}/ocgcore";
+
+    patches = [
+      # Fix linking against our Lua (different name mangling, C in Lua vs C++ in ocgcore)
+      ./ocgcore-lua-symbols.patch
+    ];
+
+    nativeBuildInputs = [
+      premake5
+    ];
+
+    # Drop when edopro version >= 41
+    buildInputs = [ lua5_3 ];
+    preBuild = ''
+      premake5 gmake2 \
+        --lua-path="${lua5_3}"
+    '';
+
+    enableParallelBuilding = true;
+
+    buildFlags = [
+      "verbose=true"
+      "config=release"
+      "ocgcoreshared"
+    ];
+
+    makeFlags = [
+      "-C"
+      "build"
+    ];
+
+    # To make sure linking errors are discovered at build time, not when edopro runs into them during loading
+    env.NIX_LDFLAGS = "--unresolved-symbols=report-all";
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm644 -t $out/lib bin/release/libocgcore*${stdenv.hostPlatform.extensions.sharedLibrary}
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "YGOPro script engine";
+      homepage = "https://github.com/edo9300/ygopro-core";
+      license = lib.licenses.agpl3Plus;
+      inherit maintainers;
+      platforms = lib.platforms.unix;
+    };
+  };
+
   edopro = stdenv.mkDerivation {
     pname = "edopro";
     version = deps.edopro-version;
 
-    src = fetchFromGitHub {
-      owner = "edo9300";
-      repo = "edopro";
-      rev = deps.edopro-rev;
-      hash = deps.edopro-hash;
-    };
+    src = edopro-src;
 
     nativeBuildInputs = [
       makeWrapper
@@ -141,10 +201,15 @@ let
     ];
 
     # nixpkgs' gcc stack currently appears to not support LTO
+    # Override where bundled ocgcore get looked up in, so we can supply ours
+    # (can't use --prebuilt-core or let it build a core on its own without making core updates impossible)
     postPatch = ''
       substituteInPlace premake5.lua \
         --replace-fail 'flags "LinkTimeOptimization"' 'removeflags "LinkTimeOptimization"'
 
+      substituteInPlace gframe/game.cpp \
+        --replace-fail 'ocgcore = LoadOCGcore(Utils::GetWorkingDirectory())' 'ocgcore = LoadOCGcore("${lib.getLib ocgcore}/lib/")'
+
       touch ocgcore/premake5.lua
     '';
 
diff --git a/pkgs/by-name/ed/edopro/update.py b/pkgs/by-name/ed/edopro/update.py
index 5e0efed21ddc..f582fe6a9d89 100755
--- a/pkgs/by-name/ed/edopro/update.py
+++ b/pkgs/by-name/ed/edopro/update.py
@@ -53,7 +53,7 @@ def get_hash(owner: str, repo: str, rev: str, submodule: bool = False) -> str:
     return out_json["hash"]
 
 
-edopro_hash = get_hash("edo9300", "edopro", edopro.commit.sha)
+edopro_hash = get_hash("edo9300", "edopro", edopro.commit.sha, submodule=True)
 irrlicht_hash = get_hash("edo9300", "irrlicht1-8-4", irrlicht.sha)
 
 asset_legacy_hash: str = (
