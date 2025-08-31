From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sun, 31 Aug 2025 09:48:54 +0000
Message-ID: <422562.c3239987723@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3239987723
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Devs suggested to switch from LuaJIT to Lua as a workaround and I confirmed it works:
```patch
diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
index e6e6fc66c0..0cd173ac82 100644
--- a/pkgs/by-name/op/openmw/package.nix
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -11,6 +11,7 @@
   collada-dom,
   ffmpeg,
   libXt,
+  lua,
   luajit,
   lz4,
   mygui,
@@ -23,6 +24,9 @@
   yaml-cpp,
 
   GLPreference ? "GLVND",
+  # aarch64-linux with LuaJIT crashes before reaching menu
+  # https://gitlab.com/OpenMW/openmw/-/issues/8689
+  useLuaJIT ? !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64),
 }:
 
 assert lib.assertOneOf "GLPreference" GLPreference [
@@ -107,7 +111,7 @@
     collada-dom
     ffmpeg
     libXt
-    luajit
+    (if useLuaJIT then luajit else lua)
     lz4
     mygui
     openal
@@ -127,6 +131,7 @@
     (lib.cmakeFeature "OpenGL_GL_PREFERENCE" GLPreference)
     (lib.cmakeBool "OPENMW_USE_SYSTEM_RECASTNAVIGATION" true)
     (lib.cmakeBool "OPENMW_OSX_DEPLOYMENT" stdenv.hostPlatform.isDarwin)
+    (lib.cmakeBool "USE_LUAJIT" useLuaJIT)
   ];
 
   meta = {
@@ -140,8 +145,6 @@
     ];
     platforms = with lib.platforms; linux ++ darwin ++ windows;
 
-    # Address not mapped to object (signal 11).
-    broken = with stdenv.hostPlatform; isAarch64 && isLinux;
     # Nixpkgs' NT infrastructure is currently incapable of building this.
     badPlatforms = lib.platforms.windows;
   };
```
