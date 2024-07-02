From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Tue, 02 Jul 2024 14:14:13 +0000
Message-ID: <324058.patch.67022339c923@nixpkgs.nixlore.dev>
In-Reply-To: <324058@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058/commits/67022339c923744425db8e930ca6db02b68e5705
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* isStatic: packages should be statically linked against the
  dependencies when possible.

* hasSharedLibraries: the platform supports dynamic linking. For
  example, if set to `false`, things like dlopen do not work. If the
  package *requires* dynamic linking (e.g. loads plugins), it should be
  considered unavailable on such platform.

That is, these are two related but distinct concepts. We shouldn’t
assume that statically linked system does not support dynamic libraries.
For example, GNU/Linux (i.e. glibc) and macOS binaries can be statically
linked but have to use dynamic program loader (dyld or ld.so).

Note that it is reasonable to set `hasSharedLibraries = false` on Linux
since the entire system is built from source (we can use C library that
does not require shared libraries, e.g. musl) and there is a useful
subset of packages that works without shared libraries.
---
 doc/stdenv/meta.chapter.md                    | 19 +++++++++++++++++++
 lib/systems/default.nix                       |  2 +-
 lib/systems/inspect.nix                       |  4 ++++
 .../manual/release-notes/rl-2411.section.md   |  5 +++++
 pkgs/os-specific/linux/systemd/default.nix    |  3 +++
 pkgs/top-level/release-haskell.nix            |  3 ++-
 pkgs/top-level/stage.nix                      | 10 ++++++++--
 7 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index b5955b96eeb6..1d069beb94ce 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -98,6 +98,15 @@ Hydra will never create prebuilt binaries for these platform types, even if they
 In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude any platforms on which the package is known not to build.
 For example, a package which requires dynamic linking and cannot be linked statically could use this:
 
+```nix
+{
+  meta.platforms = lib.platforms.all;
+  meta.badPlatforms = [{ hasSharedLibraries = false; }];
+}
+```
+
+or
+
 ```nix
 {
   meta.platforms = lib.platforms.all;
@@ -105,6 +114,16 @@ For example, a package which requires dynamic linking and cannot be linked stati
 }
 ```
 
+In the examples above, `lib.systems.inspect.platformPatterns.isStatic` is an alias for `{ isStatic = true; }` platform pattern. The difference between `isStatic` and `hasSharedLibraries` is that:
+
+* isStatic: packages should be statically linked against the dependencies when
+  possible. Dynamic linking may or may not be available.
+
+* hasSharedLibraries: the platform supports dynamic linking. For example, if set
+  to `false`, things like dlopen do not work. If the package *requires* dynamic
+  linking (e.g. must load plugins dynamically), it should be considered
+  unavailable on such platform.
+
 The [`lib.meta.availableOn`](https://github.com/NixOS/nixpkgs/blob/b03ac42b0734da3e7be9bf8d94433a5195734b19/lib/meta.nix#L95-L106) function can be used to test whether or not a package is available (i.e. buildable) on a given platform.
 Some packages use this to automatically detect the maximum set of features with which they can be built.
 For example, `systemd` [requires dynamic linking](https://github.com/systemd/systemd/issues/20600#issuecomment-912338965), and [has a `meta.badPlatforms` setting](https://github.com/NixOS/nixpkgs/blob/b03ac42b0734da3e7be9bf8d94433a5195734b19/pkgs/os-specific/linux/systemd/default.nix#L752) similar to the one above.
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 074239b3fb6f..51cf917bfff8 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -181,7 +181,7 @@ let
          || isDarwin || isSunOS || isOpenBSD || isFreeBSD || isNetBSD  # BSDs
          || isCygwin || isMinGW                                        # Windows
          || isWasm                                                     # WASM
-        ) && !isStatic;
+        ) && !isWasi && !isRedox;
 
       # The difference between `isStatic` and `hasSharedLibraries` is mainly the
       # addition of the `staticMarker` (see make-derivation.nix).  Some
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ebc7ab366876..01836be820ed 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -164,6 +164,10 @@ rec {
   # apply only to the `parsed` field.
 
   platformPatterns = mapAttrs (_: p: { parsed = {}; } // p) {
+    # Matches platforms that are statically linked. That does not imply that
+    # dynamic linking is not supported.
     isStatic = { isStatic = true; };
+    # Matches platforms that support dynamic linking.
+    hasSharedLibraries = { hasSharedLibraries = true; };
   };
 }
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index fba3d1f9c718..75cf19ef0307 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -160,6 +160,11 @@
 
 - [`lib.options.mkPackageOptionMD`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.options.mkPackageOptionMD) is now obsolete; use the identical [`lib.options.mkPackageOption`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.options.mkPackageOption) instead.
 
+- `lib.systems.elaborate` no longer sets `hasSharedLibraries` to `false` if
+  `isStatic = true`. Instead, `hasSharedLibraries` corresponds to the actual
+  platform support for shared libraries, independent of whether the packages
+  are being statically linked with their dependencies.
+
 - To facilitate dependency injection, the `imgui` package now builds a static archive using vcpkg' CMake rules.
   The derivation now installs "impl" headers selectively instead of by a wildcard.
   Use `imgui.src` if you just want to access the unpacked sources.
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 68209a4e2ccb..e2c5e104af02 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -927,6 +927,9 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     priority = 10;
     badPlatforms = [
+      # systemd uses dlopen for some features (see above).
+      { hasSharedLibraries = false; }
+      # Upstream is broken due to symbol conflicts when linking.
       # https://github.com/systemd/systemd/issues/20600#issuecomment-912338965
       lib.systems.inspect.platformPatterns.isStatic
     ];
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d2e9e58e4ba9..5711a9c0b80b 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -433,7 +433,8 @@ let
           [
             "aarch64-linux" # times out on Hydra
 
-            # Static doesn't work on darwin
+            # Darwin requires dynamic linker support that pkgsStatic disables.
+            # TODO: do not disable hasSharedLibraries in pkgsStatic?
             "x86_64-darwin"
             "aarch64-darwin"
           ] {
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 087b43c3cb14..63904ab2adb6 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -176,8 +176,13 @@ let
   # following package sets are provided:
   #
   # - pkgsCross.<system> where system is a member of lib.systems.examples
+  # - pkgsLLVM
   # - pkgsMusl
   # - pkgsi686Linux
+  # - pkgsx86_64Darwin
+  # - pkgsLinux
+  # - pkgsStatic
+  # - pkgsExtraHardening
   otherPackageSets = self: super: {
     # This maps each entry in lib.systems.examples to its own package
     # set. Each of these will contain all packages cross compiled for
@@ -269,14 +274,15 @@ let
     # Prefer appendOverlays if used repeatedly.
     extend = f: self.appendOverlays [f];
 
-    # Fully static packages.
-    # Currently uses Musl on Linux (couldn’t get static glibc to work).
+    # Fully static packages without shared libraries support.
+    # Currently uses Musl on Linux.
     pkgsStatic = nixpkgsFun ({
       overlays = [ (self': super': {
         pkgsStatic = super';
       })] ++ overlays;
       crossSystem = {
         isStatic = true;
+        hasSharedLibraries = false;
         parsed =
           if stdenv.isLinux
           then makeMuslParsedPlatform stdenv.hostPlatform.parsed
