From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] apple-sdk.privateFrameworksHook: drop
Date: Sun, 26 Jan 2025 23:52:33 +0000
Message-ID: <377168.patch.0222e50e93aa@nixpkgs.nixlore.dev>
In-Reply-To: <377168@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168/commits/0222e50e93aab2d40a72ff62a625bfe56ef2b0c5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best not to mix reverse‐engineered headers that only Apple source
releases need and the upstream SDK, and a framework search path
isn’t really worth abstracting away in a hook.
---
 .../common/add-core-symbolication.nix         | 51 -------------------
 .../common/passthru-private-frameworks.nix    |  9 ----
 pkgs/by-name/ap/apple-sdk/package.nix         |  2 -
 ...initions-needed-to-build-zlog-in-sys.patch | 48 -----------------
 .../0002-Add-CF_EXPORT-To-const-symbols.patch | 45 ----------------
 .../setup-hooks/add-private-frameworks.sh     |  6 ---
 .../IOKitTools/meson.build.in                 | 15 +++++-
 .../IOKitTools/package.nix                    |  3 +-
 .../diskdev_cmds/meson.build.in               |  4 +-
 .../diskdev_cmds/package.nix                  |  1 -
 .../system_cmds/meson.build.in                | 31 +++++++++--
 .../system_cmds/package.nix                   |  7 +--
 ...initions-needed-to-build-zlog-in-sys.patch | 48 +++++++++++++++++
 .../0002-Add-CF_EXPORT-To-const-symbols.patch | 45 ++++++++++++++++
 .../core-symbolication-headers/default.nix    | 39 ++++++++++++++
 pkgs/top-level/darwin-packages.nix            |  2 +
 16 files changed, 179 insertions(+), 177 deletions(-)
 delete mode 100644 pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix
 delete mode 100644 pkgs/by-name/ap/apple-sdk/common/passthru-private-frameworks.nix
 delete mode 100644 pkgs/by-name/ap/apple-sdk/patches/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
 delete mode 100644 pkgs/by-name/ap/apple-sdk/patches/0002-Add-CF_EXPORT-To-const-symbols.patch
 delete mode 100644 pkgs/by-name/ap/apple-sdk/setup-hooks/add-private-frameworks.sh
 create mode 100644 pkgs/os-specific/darwin/core-symbolication-headers/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
 create mode 100644 pkgs/os-specific/darwin/core-symbolication-headers/0002-Add-CF_EXPORT-To-const-symbols.patch
 create mode 100644 pkgs/os-specific/darwin/core-symbolication-headers/default.nix

diff --git a/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix b/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix
deleted file mode 100644
index 7bb655a1863b..000000000000
--- a/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-}:
-
-let
-  CoreSymbolication = stdenvNoCC.mkDerivation (finalAttrs: {
-    pname = "CoreSymbolication";
-    version = "0-unstable-2018-06-17";
-
-    src = fetchFromGitHub {
-      repo = "CoreSymbolication";
-      owner = "matthewbauer";
-      rev = "24c87c23664b3ee05dc7a5a87d647ae476a680e4";
-      hash = "sha256-PzvLq94eNhP0+rLwGMKcMzxuD6MlrNI7iT/eV0obtSE=";
-    };
-
-    patches = [
-      # Add missing symbol definitions needed to build `zlog` in system_cmds.
-      # https://github.com/matthewbauer/CoreSymbolication/pull/2
-      ../patches/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
-      ../patches/0002-Add-CF_EXPORT-To-const-symbols.patch
-    ];
-
-    dontBuild = true;
-
-    installPhase = ''
-      mkdir -p "$out/include"
-      cp *.h "$out/include"
-    '';
-
-    meta = {
-      description = "Reverse engineered headers for Apple's CoreSymbolication framework";
-      homepage = "https://github.com/matthewbauer/CoreSymbolication";
-      license = lib.licenses.mit;
-      maintainers = lib.teams.darwin.members;
-      platforms = lib.platforms.darwin;
-    };
-  });
-in
-self: super: {
-  buildPhase =
-    super.buildPhase or ""
-    + ''
-      mkdir -p System/Library/PrivateFrameworks/CoreSymbolication.framework/Versions/A/Headers
-      ln -s A System/Library/PrivateFrameworks/CoreSymbolication.framework/Versions/Current
-      ln -s Versions/Current/Headers System/Library/PrivateFrameworks/CoreSymbolication.framework/Headers
-      cp '${CoreSymbolication}/include/'*.h System/Library/PrivateFrameworks/CoreSymbolication.framework/Versions/A/Headers
-    '';
-}
diff --git a/pkgs/by-name/ap/apple-sdk/common/passthru-private-frameworks.nix b/pkgs/by-name/ap/apple-sdk/common/passthru-private-frameworks.nix
deleted file mode 100644
index 7d3897dc1dcc..000000000000
--- a/pkgs/by-name/ap/apple-sdk/common/passthru-private-frameworks.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ makeSetupHook, sdkVersion }:
-
-self: super: {
-  passthru = super.passthru or { } // {
-    privateFrameworksHook = makeSetupHook {
-      name = "apple-sdk-private-frameworks-hook";
-    } ../setup-hooks/add-private-frameworks.sh;
-  };
-}
diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 7470adbbcc13..ef47bfbbce58 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -31,9 +31,7 @@ let
 
   phases = lib.composeManyExtensions (
     [
-      (callPackage ./common/add-core-symbolication.nix { })
       (callPackage ./common/derivation-options.nix { })
-      (callPackage ./common/passthru-private-frameworks.nix { inherit sdkVersion; })
       (callPackage ./common/passthru-source-release-files.nix { inherit sdkVersion; })
       (callPackage ./common/remove-disallowed-packages.nix { })
     ]
diff --git a/pkgs/by-name/ap/apple-sdk/patches/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch b/pkgs/by-name/ap/apple-sdk/patches/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
deleted file mode 100644
index 681970cb2f71..000000000000
--- a/pkgs/by-name/ap/apple-sdk/patches/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 6531da946949a94643e6d8424236174ae64fe0ca Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 30 Sep 2023 18:02:39 -0400
-Subject: [PATCH 1/2] Add function definitions needed to build zlog in
- system_cmds
-
----
- CoreSymbolication.h | 10 +++++++---
- 1 file changed, 7 insertions(+), 3 deletions(-)
-
-diff --git a/CoreSymbolication.h b/CoreSymbolication.h
-index a413860..f3cf63f 100644
---- a/CoreSymbolication.h
-+++ b/CoreSymbolication.h
-@@ -324,7 +324,9 @@ CSSymbolOwnerEditRelocations
- CSSymbolOwnerForeachRegion
- CSSymbolOwnerForeachRegionWithName
- CSSymbolOwnerForeachSection
--CSSymbolOwnerForeachSegment
-+*/
-+void CSSymbolOwnerForeachSegment(CSSymbolOwnerRef owner, void (^block)(CSSegmentRef));
-+/*
- CSSymbolOwnerForeachSourceInfo
- CSSymbolOwnerForeachSymbol
-  */
-@@ -333,7 +335,9 @@ void CSSymbolOwnerForeachSymbolWithName(CSSymbolOwnerRef owner,  const char *sna
- /*
- CSSymbolOwnerGetArchitecture
- CSSymbolOwnerGetBaseAddress
--CSSymbolOwnerGetCFUUIDBytes
-+*/
-+const CFUUIDBytes* CSSymbolOwnerGetCFUUIDBytes(CSSymbolOwnerRef owner);
-+/*
- CSSymbolOwnerGetCompatibilityVersion
- CSSymbolOwnerGetCurrentVersion
- CSSymbolOwnerGetDataFlags
-@@ -390,7 +394,7 @@ CSSymbolOwnerSetLoadTimestamp
- CSSymbolOwnerSetPath
- CSSymbolOwnerSetRelocationCount
-  */
--CSSymbolOwnerSetTransientUserData(CSSymbolOwnerRef owner, uint32_t gen);
-+void CSSymbolOwnerSetTransientUserData(CSSymbolOwnerRef owner, uint32_t gen);
-  /*
- CSSymbolOwnerSetUnloadTimestamp
- */
--- 
-2.44.1
-
diff --git a/pkgs/by-name/ap/apple-sdk/patches/0002-Add-CF_EXPORT-To-const-symbols.patch b/pkgs/by-name/ap/apple-sdk/patches/0002-Add-CF_EXPORT-To-const-symbols.patch
deleted file mode 100644
index 01f934be6ef4..000000000000
--- a/pkgs/by-name/ap/apple-sdk/patches/0002-Add-CF_EXPORT-To-const-symbols.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From ae7ac6a7043dbae8e63d6ce5e63dfaf02b5977fe Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 30 Sep 2023 18:37:18 -0400
-Subject: [PATCH 2/2] Add CF_EXPORT To const symbols
-
----
- CoreSymbolication.h | 15 ++++++++-------
- 1 file changed, 8 insertions(+), 7 deletions(-)
-
-diff --git a/CoreSymbolication.h b/CoreSymbolication.h
-index f3cf63f..4124a54 100644
---- a/CoreSymbolication.h
-+++ b/CoreSymbolication.h
-@@ -49,6 +49,7 @@
- 
- 
- #include <CoreFoundation/CoreFoundation.h>
-+#include <CoreFoundation/CFBase.h>
- #include <mach/mach.h>
- 
- 
-@@ -139,13 +140,13 @@ typedef void (^CSSegmentIterator)(CSSegmentRef segment);
-  * External symbols
-  */
- 
--const char* kCSRegionMachHeaderName;
--const CSDictionaryKeyCallBacks kCSTypeDictionaryKeyCallBacks;
--const CSDictionaryValueCallBacks kCSTypeDictionaryValueCallBacks;
--const CSDictionaryKeyCallBacks kCSTypeDictionaryWeakKeyCallBacks;
--const CSDictionaryValueCallBacks kCSTypeDictionaryWeakValueCallBacks;
--const CSSetCallBacks kCSTypeSetCallBacks;
--const CSSetCallBacks kCSTypeSetWeakCallBacks;
-+CF_EXPORT const char* kCSRegionMachHeaderName;
-+CF_EXPORT const CSDictionaryKeyCallBacks kCSTypeDictionaryKeyCallBacks;
-+CF_EXPORT const CSDictionaryValueCallBacks kCSTypeDictionaryValueCallBacks;
-+CF_EXPORT const CSDictionaryKeyCallBacks kCSTypeDictionaryWeakKeyCallBacks;
-+CF_EXPORT const CSDictionaryValueCallBacks kCSTypeDictionaryWeakValueCallBacks;
-+CF_EXPORT const CSSetCallBacks kCSTypeSetCallBacks;
-+CF_EXPORT const CSSetCallBacks kCSTypeSetWeakCallBacks;
- 
- 
- /*
--- 
-2.44.1
-
diff --git a/pkgs/by-name/ap/apple-sdk/setup-hooks/add-private-frameworks.sh b/pkgs/by-name/ap/apple-sdk/setup-hooks/add-private-frameworks.sh
deleted file mode 100644
index d5c48e3dd879..000000000000
--- a/pkgs/by-name/ap/apple-sdk/setup-hooks/add-private-frameworks.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-function enablePrivateFrameworks() {
-    export NIX_CFLAGS_COMPILE+=" -iframework $DEVELOPER_DIR/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/PrivateFrameworks"
-    export NIX_LDFLAGS+=" -F$DEVELOPER_DIR/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/PrivateFrameworks"
-}
-
-preConfigureHooks+=(enablePrivateFrameworks)
diff --git a/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/meson.build.in
index b736b604a4b9..1b1fd3b8b333 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/meson.build.in
@@ -2,7 +2,18 @@
 # See: https://github.com/apple-oss-distributions/IOKitTools/blob/main/IOKitTools.xcodeproj/project.pbxproj
 
 # Project settings
-project('IOKitTools', 'c', version : '@version@')
+project(
+    'IOKitTools',
+    'c',
+    'meson_version' : '>=1.2',
+    version : '@version@',
+    default_options : {
+        # TODO: Figure out why we can’t pass `paths` to `dependency()`,
+        # which would be preferable.
+        'c_args': [ '-iframeworkwithsysroot', '/System/Library/PrivateFrameworks' ],
+        'objc_args': [ '-iframeworkwithsysroot', '/System/Library/PrivateFrameworks' ],
+    },
+)
 
 
 # Dependencies
@@ -12,7 +23,7 @@ ncurses = dependency('ncurses')
 
 core_foundation = dependency('appleframeworks', modules : 'CoreFoundation')
 iokit = dependency('appleframeworks', modules : 'IOKit')
-core_symbolication = dependency('appleframeworks', modules : 'CoreSymbolication')
+core_symbolication = dependency('CoreSymbolication', method : 'extraframework')
 perfdata = dependency('appleframeworks', modules : 'perfdata')
 
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix b/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix
index 7d3077b10e4e..4256d4e2dc9f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix
@@ -2,6 +2,7 @@
   lib,
   apple-sdk,
   mkAppleDerivation,
+  darwin,
   ncurses,
   pkg-config,
   stdenvNoCC,
@@ -51,7 +52,7 @@ mkAppleDerivation {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    apple-sdk.privateFrameworksHook
+    darwin.CoreSymbolication-headers
     ncurses
   ];
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
index 00270488507a..0aed6fc0077e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
@@ -8,7 +8,6 @@ project('diskdev_cmds', 'c', 'objc', version : '@version@')
 # Dependencies
 cc = meson.get_compiler('c')
 
-apfs = dependency('appleframeworks', modules : 'APFS')
 removefile = cc.find_library('removefile')
 
 
@@ -111,7 +110,7 @@ executable(
         # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/attr.h#L300
         '-DVOL_CAP_FMT_SEALED=0x02000000',
     ],
-    dependencies : [ apfs, libdisk ],
+    dependencies : [ libdisk ],
     include_directories : [ 'edt_fstab', 'fsck.tproj', 'mount_flags_dir' ],
     install : true,
     link_args : host_machine.cpu_family() == 'x86_64' ? [ '-Wl,-undefined,dynamic_lookup' ] : [ ],
@@ -213,7 +212,6 @@ executable(
         # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/attr.h#L300
         '-DVOL_CAP_FMT_SEALED=0x02000000',
     ],
-    dependencies : [ apfs ],
     install : true,
     sources : [
         'mount_flags_dir/mount_flags.c',
diff --git a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix
index edc71e50e868..119cae94db0a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix
@@ -59,7 +59,6 @@ mkAppleDerivation {
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   buildInputs = [
-    apple-sdk.privateFrameworksHook
     libutil
     removefile
   ];
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
index f12b3fe41b92..21fab32bf3eb 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
@@ -3,7 +3,30 @@
 
 
 # Project settings
-project('system_cmds', 'c', 'objc', version : '@version@')
+project(
+    'system_cmds',
+    'c',
+    'objc',
+    meson_version : '>=1.2',
+    version : '@version@',
+    default_options : {
+        # TODO: Figure out why we can’t pass `paths` to `dependency()`,
+        # which would be preferable.
+        'c_args': [
+            '-iframeworkwithsysroot',
+            '/System/Library/PrivateFrameworks',
+            '-iframeworkwithsysroot',
+            '/System/Library/Frameworks/OpenDirectory.framework/Frameworks',
+        ],
+        'objc_args': [
+            '-iframeworkwithsysroot',
+            '/System/Library/PrivateFrameworks',
+            '-iframeworkwithsysroot',
+            '/System/Library/Frameworks/OpenDirectory.framework/Frameworks',
+        ],
+    },
+)
+
 
 add_project_arguments(
     '-D__FreeBSD__',
@@ -27,11 +50,11 @@ fake_gperf = find_program('awk', required : true)
 
 ## Frameworks
 core_foundation = dependency('appleframeworks', modules : 'CoreFoundation')
-core_symbolication = dependency('appleframeworks', modules : 'CoreSymbolication')
+core_symbolication = dependency('CoreSymbolication', method : 'extraframework')
 directory_service = dependency('appleframeworks', modules : 'DirectoryService')
 iokit = dependency('appleframeworks', modules : 'IOKit')
 open_directory = dependency('appleframeworks', modules : 'OpenDirectory')
-cfopen_directory = dependency('appleframeworks', modules : 'CFOpenDirectory')
+cfopen_directory = dependency('CFOpenDirectory', method : 'extraframework')
 
 
 ## Libraries
@@ -53,7 +76,7 @@ endif
 # Generators
 pgperf = generator(
     fake_gperf,
-    arguments : [ '-f', meson.source_root() + '/getconf/fake-gperf.awk', '@INPUT@' ],
+    arguments : [ '-f', meson.project_source_root() + '/getconf/fake-gperf.awk', '@INPUT@' ],
     capture : true,
     output : '@BASENAME@.gperf.c',
 )
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
index 5e2b5ea0f834..5b9d615a9d53 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
@@ -3,6 +3,7 @@
   apple-sdk,
   apple-sdk_12,
   mkAppleDerivation,
+  darwin,
   ncurses,
   openpam,
   pkg-config,
@@ -96,14 +97,10 @@ mkAppleDerivation {
     sed -e '/    if (os_feature_enabled(cronBTMToggle, cronBTMCheck))/,/    }/d' -i atrun/atrun.c
   '';
 
-  preConfigure = ''
-    export NIX_CFLAGS_COMPILE+=" -iframework $SDKROOT/System/Library/Frameworks/OpenDirectory.framework/Frameworks"
-  '';
-
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   buildInputs = [
-    apple-sdk.privateFrameworksHook
+    darwin.CoreSymbolication-headers
     ncurses
     openpam
   ];
diff --git a/pkgs/os-specific/darwin/core-symbolication-headers/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch b/pkgs/os-specific/darwin/core-symbolication-headers/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
new file mode 100644
index 000000000000..681970cb2f71
--- /dev/null
+++ b/pkgs/os-specific/darwin/core-symbolication-headers/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
@@ -0,0 +1,48 @@
+From 6531da946949a94643e6d8424236174ae64fe0ca Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 30 Sep 2023 18:02:39 -0400
+Subject: [PATCH 1/2] Add function definitions needed to build zlog in
+ system_cmds
+
+---
+ CoreSymbolication.h | 10 +++++++---
+ 1 file changed, 7 insertions(+), 3 deletions(-)
+
+diff --git a/CoreSymbolication.h b/CoreSymbolication.h
+index a413860..f3cf63f 100644
+--- a/CoreSymbolication.h
++++ b/CoreSymbolication.h
+@@ -324,7 +324,9 @@ CSSymbolOwnerEditRelocations
+ CSSymbolOwnerForeachRegion
+ CSSymbolOwnerForeachRegionWithName
+ CSSymbolOwnerForeachSection
+-CSSymbolOwnerForeachSegment
++*/
++void CSSymbolOwnerForeachSegment(CSSymbolOwnerRef owner, void (^block)(CSSegmentRef));
++/*
+ CSSymbolOwnerForeachSourceInfo
+ CSSymbolOwnerForeachSymbol
+  */
+@@ -333,7 +335,9 @@ void CSSymbolOwnerForeachSymbolWithName(CSSymbolOwnerRef owner,  const char *sna
+ /*
+ CSSymbolOwnerGetArchitecture
+ CSSymbolOwnerGetBaseAddress
+-CSSymbolOwnerGetCFUUIDBytes
++*/
++const CFUUIDBytes* CSSymbolOwnerGetCFUUIDBytes(CSSymbolOwnerRef owner);
++/*
+ CSSymbolOwnerGetCompatibilityVersion
+ CSSymbolOwnerGetCurrentVersion
+ CSSymbolOwnerGetDataFlags
+@@ -390,7 +394,7 @@ CSSymbolOwnerSetLoadTimestamp
+ CSSymbolOwnerSetPath
+ CSSymbolOwnerSetRelocationCount
+  */
+-CSSymbolOwnerSetTransientUserData(CSSymbolOwnerRef owner, uint32_t gen);
++void CSSymbolOwnerSetTransientUserData(CSSymbolOwnerRef owner, uint32_t gen);
+  /*
+ CSSymbolOwnerSetUnloadTimestamp
+ */
+-- 
+2.44.1
+
diff --git a/pkgs/os-specific/darwin/core-symbolication-headers/0002-Add-CF_EXPORT-To-const-symbols.patch b/pkgs/os-specific/darwin/core-symbolication-headers/0002-Add-CF_EXPORT-To-const-symbols.patch
new file mode 100644
index 000000000000..01f934be6ef4
--- /dev/null
+++ b/pkgs/os-specific/darwin/core-symbolication-headers/0002-Add-CF_EXPORT-To-const-symbols.patch
@@ -0,0 +1,45 @@
+From ae7ac6a7043dbae8e63d6ce5e63dfaf02b5977fe Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 30 Sep 2023 18:37:18 -0400
+Subject: [PATCH 2/2] Add CF_EXPORT To const symbols
+
+---
+ CoreSymbolication.h | 15 ++++++++-------
+ 1 file changed, 8 insertions(+), 7 deletions(-)
+
+diff --git a/CoreSymbolication.h b/CoreSymbolication.h
+index f3cf63f..4124a54 100644
+--- a/CoreSymbolication.h
++++ b/CoreSymbolication.h
+@@ -49,6 +49,7 @@
+ 
+ 
+ #include <CoreFoundation/CoreFoundation.h>
++#include <CoreFoundation/CFBase.h>
+ #include <mach/mach.h>
+ 
+ 
+@@ -139,13 +140,13 @@ typedef void (^CSSegmentIterator)(CSSegmentRef segment);
+  * External symbols
+  */
+ 
+-const char* kCSRegionMachHeaderName;
+-const CSDictionaryKeyCallBacks kCSTypeDictionaryKeyCallBacks;
+-const CSDictionaryValueCallBacks kCSTypeDictionaryValueCallBacks;
+-const CSDictionaryKeyCallBacks kCSTypeDictionaryWeakKeyCallBacks;
+-const CSDictionaryValueCallBacks kCSTypeDictionaryWeakValueCallBacks;
+-const CSSetCallBacks kCSTypeSetCallBacks;
+-const CSSetCallBacks kCSTypeSetWeakCallBacks;
++CF_EXPORT const char* kCSRegionMachHeaderName;
++CF_EXPORT const CSDictionaryKeyCallBacks kCSTypeDictionaryKeyCallBacks;
++CF_EXPORT const CSDictionaryValueCallBacks kCSTypeDictionaryValueCallBacks;
++CF_EXPORT const CSDictionaryKeyCallBacks kCSTypeDictionaryWeakKeyCallBacks;
++CF_EXPORT const CSDictionaryValueCallBacks kCSTypeDictionaryWeakValueCallBacks;
++CF_EXPORT const CSSetCallBacks kCSTypeSetCallBacks;
++CF_EXPORT const CSSetCallBacks kCSTypeSetWeakCallBacks;
+ 
+ 
+ /*
+-- 
+2.44.1
+
diff --git a/pkgs/os-specific/darwin/core-symbolication-headers/default.nix b/pkgs/os-specific/darwin/core-symbolication-headers/default.nix
new file mode 100644
index 000000000000..77433d11c1aa
--- /dev/null
+++ b/pkgs/os-specific/darwin/core-symbolication-headers/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "CoreSymbolication-headers";
+  version = "0-unstable-2018-06-17";
+
+  src = fetchFromGitHub {
+    repo = "CoreSymbolication";
+    owner = "matthewbauer";
+    rev = "24c87c23664b3ee05dc7a5a87d647ae476a680e4";
+    hash = "sha256-PzvLq94eNhP0+rLwGMKcMzxuD6MlrNI7iT/eV0obtSE=";
+  };
+
+  patches = [
+    # Add missing symbol definitions needed to build `zlog` in system_cmds.
+    # https://github.com/matthewbauer/CoreSymbolication/pull/2
+    ./0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
+    ./0002-Add-CF_EXPORT-To-const-symbols.patch
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p "$out/include/CoreSymbolication"
+    cp *.h "$out/include/CoreSymbolication"
+  '';
+
+  meta = {
+    description = "Reverse engineered headers for Apple's CoreSymbolication framework";
+    homepage = "https://github.com/matthewbauer/CoreSymbolication";
+    license = lib.licenses.mit;
+    maintainers = lib.teams.darwin.members;
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 45d11eea6c70..828a146d5b4c 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -171,6 +171,8 @@ makeScopeWithSplicing' {
       # Removes propagated packages from the stdenv, so those packages can be built without depending upon themselves.
       bootstrapStdenv = mkBootstrapStdenv pkgs.stdenv;
 
+      CoreSymbolication-headers = pkgs.callPackage ../os-specific/darwin/core-symbolication-headers { };
+
       libSystem = callPackage ../os-specific/darwin/libSystem { };
 
       # TODO(@connorbaker): See https://github.com/NixOS/nixpkgs/issues/229389.
