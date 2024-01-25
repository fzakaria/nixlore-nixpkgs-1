From: "Alexandros Liarokapis" <liarokapis.v@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Decrease the size of arm-none-eabi when using newlib-nano as libc.
Date: Thu, 25 Jan 2024 00:00:31 +0000
Message-ID: <283629.patch.d2f6ec337c8e@nixpkgs.nixlore.dev>
In-Reply-To: <283629@nixpkgs.nixlore.dev>
References: <283629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283629/commits/d2f6ec337c8e2dfab68204604b72e400c8624dbd
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newlib-nano is used to decrease the produced binary size as much as
possible.

As such, it is usually built with -Os optimization flags
along with -fdata-sections and -ffunction-sections flags to allow
better discarding using `-Wl,--gc-sections`.

Libstdc++ in this case should also be built with the same flags and with
disabled exceptions in order to reduce it's binary size considerably.

The above match the behavior of the upstream GNU Arm Embedded toolchain.
---
 .../gcc/common/extra-target-flags.nix         | 33 +++++++++++--------
 pkgs/development/misc/newlib/default.nix      |  8 +++++
 2 files changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/extra-target-flags.nix b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
index 30a24185e3b4..241f8c01080a 100644
--- a/pkgs/development/compilers/gcc/common/extra-target-flags.nix
+++ b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
@@ -8,26 +8,33 @@ in
   # For non-cross builds these flags are currently assigned in builder.sh.
   # It would be good to consolidate the generation of makeFlags
   # ({C,CXX,LD}FLAGS_FOR_{BUILD,TARGET}, etc...) at some point.
-  EXTRA_FLAGS_FOR_TARGET = let
+  EXTRA_FLAGS_FOR_TARGET =
+    let
+      commonFlags = "-O2";
+      nanoFlags = "-Os -fdata-sections -ffunction-sections -fno-exceptions";
       mkFlags = dep: langD: lib.optionals (targetPlatform != hostPlatform && dep != null && !langD) ([
-        "-O2 -idirafter ${lib.getDev dep}${dep.incdir or "/include"}"
+        (if targetPlatform.isNone && targetPlatform.libc == "newlib-nano" then nanoFlags else commonFlags)
+        "-idirafter ${lib.getDev dep}${dep.incdir or "/include"}"
       ] ++ lib.optionals (! withoutTargetLibc) [
         "-B${lib.getLib dep}${dep.libdir or "/lib"}"
       ]);
-    in mkFlags libcCross langD
-       ++ lib.optionals (!withoutTargetLibc) (mkFlags (threadsCross.package or null) langD)
-    ;
+    in
+    mkFlags libcCross langD
+    ++ lib.optionals (!withoutTargetLibc) (mkFlags (threadsCross.package or null) langD)
+  ;
 
-  EXTRA_LDFLAGS_FOR_TARGET = let
+  EXTRA_LDFLAGS_FOR_TARGET =
+    let
       mkFlags = dep: lib.optionals (targetPlatform != hostPlatform && dep != null) ([
         "-Wl,-L${lib.getLib dep}${dep.libdir or "/lib"}"
       ] ++ (if withoutTargetLibc then [
-          "-B${lib.getLib dep}${dep.libdir or "/lib"}"
-        ] else [
-          "-Wl,-rpath,${lib.getLib dep}${dep.libdir or "/lib"}"
-          "-Wl,-rpath-link,${lib.getLib dep}${dep.libdir or "/lib"}"
+        "-B${lib.getLib dep}${dep.libdir or "/lib"}"
+      ] else [
+        "-Wl,-rpath,${lib.getLib dep}${dep.libdir or "/lib"}"
+        "-Wl,-rpath-link,${lib.getLib dep}${dep.libdir or "/lib"}"
       ]));
-    in mkFlags libcCross
-       ++ lib.optionals (!withoutTargetLibc) (mkFlags (threadsCross.package or null))
-    ;
+    in
+    mkFlags libcCross
+    ++ lib.optionals (!withoutTargetLibc) (mkFlags (threadsCross.package or null))
+  ;
 }
diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index f9490ac1d2bf..f9df98d56875 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -88,6 +88,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontDisableStatic = true;
 
+  preBuild = lib.optionalString nanoizeNewlib (
+    let
+      flags = "-Os -fdata-sections -ffunction-sections";
+    in ''
+    makeFlagsArray+=(CFLAGS="${flags}" CXXFLAGS="${flags}")
+    ''
+  );
+
   # apply necessary nano changes from https://developer.arm.com/-/media/Files/downloads/gnu/12.2.rel1/manifest/copy_nano_libraries.sh?rev=4c50be6ccb9c4205a5262a3925317073&hash=1375A7B0A1CD0DB9B9EB0D2B574ADF66
   postInstall = lib.optionalString nanoizeNewlib ''
     mkdir -p $out${finalAttrs.passthru.incdir}/newlib-nano
