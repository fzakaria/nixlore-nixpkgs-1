From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetype, pixman: restore flatten include hack for now, but better
Date: Thu, 17 Oct 2024 12:24:55 +0000
Message-ID: <349274.patch.a7b40b71cde5@nixpkgs.nixlore.dev>
In-Reply-To: <349274@nixpkgs.nixlore.dev>
References: <349274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349274/commits/a7b40b71cde5ff0ec4e6b26b723b081f4ff9704b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/flatten-include-hack/default.nix |  2 ++
 .../flatten-include-hack-hook.sh                 | 16 ++++++++++++++++
 pkgs/development/libraries/freetype/default.nix  |  3 ++-
 pkgs/development/libraries/pixman/default.nix    |  4 +++-
 pkgs/top-level/all-packages.nix                  |  2 ++
 5 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/flatten-include-hack/default.nix
 create mode 100644 pkgs/build-support/setup-hooks/flatten-include-hack/flatten-include-hack-hook.sh

diff --git a/pkgs/build-support/setup-hooks/flatten-include-hack/default.nix b/pkgs/build-support/setup-hooks/flatten-include-hack/default.nix
new file mode 100644
index 000000000000..74bbf5673292
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/flatten-include-hack/default.nix
@@ -0,0 +1,2 @@
+{ makeSetupHook }:
+makeSetupHook { name = "flatten-include-hack-hook"; } ./flatten-include-hack-hook.sh
diff --git a/pkgs/build-support/setup-hooks/flatten-include-hack/flatten-include-hack-hook.sh b/pkgs/build-support/setup-hooks/flatten-include-hack/flatten-include-hack-hook.sh
new file mode 100644
index 000000000000..b860d4755648
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/flatten-include-hack/flatten-include-hack-hook.sh
@@ -0,0 +1,16 @@
+# shellcheck shell=bash
+
+# This is a horrible hack. You should not use this.
+
+flattenIncludes() {
+    (
+        cd "${!outputInclude}/include" || exit
+        for file in */*; do
+            target=$(basename "$file")
+            echo "[HACK] Symlinking include $file to flattened path $target..."
+            ln -s "$file" "$target"
+        done
+    )
+}
+
+preFixupHooks+=(flattenIncludes)
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 1586ce27e69f..034ba4c33839 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -33,6 +33,7 @@
 , texmacs
 , ttfautohint
 , testers
+, __flattenIncludeHackHook
 }:
 
 
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ zlib bzip2 brotli libpng ]; # needed when linking against freetype
 
   # dependence on harfbuzz is looser than the reverse dependence
-  nativeBuildInputs = [ pkg-config which ]
+  nativeBuildInputs = [ pkg-config which __flattenIncludeHackHook ]
     ++ lib.optional (!stdenv.hostPlatform.isWindows) makeWrapper
     # FreeType requires GNU Make, which is not part of stdenv on FreeBSD.
     ++ lib.optional (!stdenv.hostPlatform.isLinux) gnumake;
diff --git a/pkgs/development/libraries/pixman/default.nix b/pkgs/development/libraries/pixman/default.nix
index b5bdcec35e56..0678539b79a3 100644
--- a/pkgs/development/libraries/pixman/default.nix
+++ b/pkgs/development/libraries/pixman/default.nix
@@ -18,6 +18,8 @@
 
 , gitUpdater
 , testers
+
+, __flattenIncludeHackHook
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = !stdenv.hostPlatform.isStatic;
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
+  nativeBuildInputs = [ meson ninja pkg-config __flattenIncludeHackHook ];
 
   buildInputs = [ libpng ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b26388f2ab9c..7f09c5329365 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -161,6 +161,8 @@ with pkgs;
 
   ### BUILD SUPPORT
 
+  __flattenIncludeHackHook = callPackage ../build-support/setup-hooks/flatten-include-hack { };
+
   autoreconfHook = callPackage (
     { makeSetupHook, autoconf, automake, gettext, libtool }:
     makeSetupHook {
