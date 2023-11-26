From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tup: decompose setup hook into more functions
Date: Sun, 26 Nov 2023 15:34:09 +0000
Message-ID: <270166.patch.010fa7181217@nixpkgs.nixlore.dev>
In-Reply-To: <270166@nixpkgs.nixlore.dev>
References: <270166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270166/commits/010fa7181217b61e6c80c4c4b8fd8f1538b0193f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to call the body of the configure and build
phases without calling or changing the order of other hooks.
---
 pkgs/by-name/tu/tup/fusermount-setuid.patch   | 31 +++++++
 pkgs/by-name/tu/tup/package.nix               | 81 +++++++++++++++++++
 pkgs/by-name/tu/tup/setup-hook.sh             | 47 +++++++++++
 .../tools/build-managers/tup/default.nix      | 81 -------------------
 .../tup/fusermount-setuid.patch               | 31 -------
 .../tools/build-managers/tup/setup-hook.sh    | 44 ----------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 159 insertions(+), 158 deletions(-)
 create mode 100644 pkgs/by-name/tu/tup/fusermount-setuid.patch
 create mode 100644 pkgs/by-name/tu/tup/package.nix
 create mode 100644 pkgs/by-name/tu/tup/setup-hook.sh
 delete mode 100644 pkgs/development/tools/build-managers/tup/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/tup/fusermount-setuid.patch
 delete mode 100644 pkgs/development/tools/build-managers/tup/setup-hook.sh

diff --git a/pkgs/by-name/tu/tup/fusermount-setuid.patch b/pkgs/by-name/tu/tup/fusermount-setuid.patch
new file mode 100644
index 000000000000..34b77ab8659a
--- /dev/null
+++ b/pkgs/by-name/tu/tup/fusermount-setuid.patch
@@ -0,0 +1,31 @@
+# Tup needs a setuid fusermount which may be outside $PATH.
+
+diff --git a/src/tup/server/fuse_server.c b/src/tup/server/fuse_server.c
+index d4ab648d..2dc9294b 100644
+--- a/src/tup/server/fuse_server.c
++++ b/src/tup/server/fuse_server.c
+@@ -105,16 +105,21 @@ static void *fuse_thread(void *arg)
+ #if defined(__linux__)
+ static int os_unmount(void)
+ {
+-	int rc;
+ #ifdef FUSE3
+-	rc = system("fusermount3 -u -z " TUP_MNT);
++#define FUSERMOUNT "fusermount3"
+ #else
+-	rc = system("fusermount -u -z " TUP_MNT);
++#define FUSERMOUNT "fusermount"
+ #endif
++	int rc;
++	const char *cmd = (access("/run/wrappers/bin/" FUSERMOUNT, X_OK) == 0)
++		? "/run/wrappers/bin/" FUSERMOUNT " -u -z " TUP_MNT
++		: FUSERMOUNT " -u -z " TUP_MNT;
++	rc = system(cmd);
+ 	if(rc == -1) {
+ 		perror("system");
+ 	}
+ 	return rc;
++#undef FUSERMOUNT
+ }
+ #elif defined(__APPLE__)
+ static int os_unmount(void)
diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
new file mode 100644
index 000000000000..902508129cb2
--- /dev/null
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -0,0 +1,81 @@
+{ lib, stdenv, fetchFromGitHub, fuse3, macfuse-stubs, pkg-config, sqlite, pcre }:
+
+let
+  fuse = if stdenv.isDarwin then macfuse-stubs else fuse3;
+in stdenv.mkDerivation rec {
+  pname = "tup";
+  version = "0.7.11";
+  outputs = [ "bin" "man" "out" ];
+
+  src = fetchFromGitHub {
+    owner = "gittup";
+    repo = "tup";
+    rev = "v${version}";
+    hash = "sha256-Q2Y5ErcfhLChi9Wezn8+7eNXYX2UXW1fBOqEclmgzOo=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ fuse pcre sqlite ];
+
+  patches = [ ./fusermount-setuid.patch ];
+
+  configurePhase = ''
+    substituteInPlace  src/tup/link.sh --replace '`git describe' '`echo ${version}'
+
+    for f in Tupfile Tuprules.tup src/tup/server/Tupfile build.sh; do
+      substituteInPlace "$f" \
+        --replace "pkg-config"  "${stdenv.cc.targetPrefix}pkg-config" \
+        --replace "pcre-config" "${stdenv.cc.targetPrefix}pkg-config libpcre"
+    done
+
+    cat << EOF > tup.config
+    CONFIG_CC=${stdenv.cc.targetPrefix}cc
+    CONFIG_AR=${stdenv.cc.targetPrefix}ar
+    CONFIG_TUP_USE_SYSTEM_SQLITE=y
+    EOF
+  '';
+
+  # Regular tup builds require fusermount to have suid, which nix cannot
+  # currently provide in a build environment, so we bootstrap and use 'tup
+  # generate' instead
+  buildPhase = ''
+    runHook preBuild
+    ./build.sh
+    ./build/tup init
+    ./build/tup generate script.sh
+    ./script.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D tup -t $bin/bin/
+    install -D tup.1 -t $man/share/man/man1/
+    runHook postInstall
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  meta = with lib; {
+    description = "A fast, file-based build system";
+    longDescription = ''
+      Tup is a file-based build system for Linux, OSX, and Windows. It inputs a list
+      of file changes and a directed acyclic graph (DAG), then processes the DAG to
+      execute the appropriate commands required to update dependent files. Updates are
+      performed with very little overhead since tup implements powerful build
+      algorithms to avoid doing unnecessary work. This means you can stay focused on
+      your project rather than on your build system.
+    '';
+    homepage = "https://gittup.org/tup/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ehmry ];
+    platforms = platforms.unix;
+
+    # TODO: Remove once nixpkgs uses newer SDKs that supports '*at' functions.
+    # Probably MacOS SDK 10.13 or later. Check the current version in
+    # ../../../../os-specific/darwin/apple-sdk/default.nix
+    #
+    # https://github.com/gittup/tup/commit/3697c74
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/by-name/tu/tup/setup-hook.sh b/pkgs/by-name/tu/tup/setup-hook.sh
new file mode 100644
index 000000000000..a9fbf35c32f8
--- /dev/null
+++ b/pkgs/by-name/tu/tup/setup-hook.sh
@@ -0,0 +1,47 @@
+#!/bin/sh
+
+tupConfigure() {
+    echo -n CONFIG_TUP_ARCH= >> tup.config
+    case "$system" in
+    "i686-*")      echo i386 >> tup.config;;
+    "x86_64-*")    echo x86_64 >> tup.config;;
+    "powerpc-*")   echo powerpc >> tup.config;;
+    "powerpc64-*") echo powerpc64 >> tup.config;;
+    "ia64-*")      echo ia64 >> tup.config;;
+    "alpha-*")     echo alpha >> tup.config;;
+    "sparc-*")     echo sparc >> tup.config;;
+    "aarch64-*")   echo arm64 >> tup.config;;
+    "arm*")        echo arm >> tup.config;;
+    esac
+
+    echo "${tupConfig-}" >> tup.config
+
+    tup init
+    tup generate --verbose tupBuild.sh
+}
+
+tupConfigurePhase() {
+    runHook preConfigure
+    tupConfigure
+    runHook postConfigure
+}
+
+if [ -z "${dontUseTupConfigure-}" -a -z "${configurePhase-}" ]; then
+    configurePhase=tupConfigurePhase
+fi
+
+tupBuild() {
+    pushd .
+    ./tupBuild.sh
+    popd
+}
+
+tupBuildPhase() {
+    runHook preBuild
+    tupBuild
+    runHook postBuild
+}
+
+if [ -z "${dontUseTupBuild-}" -a -z "${buildPhase-}" ]; then
+    buildPhase=tupBuildPhase
+fi
diff --git a/pkgs/development/tools/build-managers/tup/default.nix b/pkgs/development/tools/build-managers/tup/default.nix
deleted file mode 100644
index 902508129cb2..000000000000
--- a/pkgs/development/tools/build-managers/tup/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fuse3, macfuse-stubs, pkg-config, sqlite, pcre }:
-
-let
-  fuse = if stdenv.isDarwin then macfuse-stubs else fuse3;
-in stdenv.mkDerivation rec {
-  pname = "tup";
-  version = "0.7.11";
-  outputs = [ "bin" "man" "out" ];
-
-  src = fetchFromGitHub {
-    owner = "gittup";
-    repo = "tup";
-    rev = "v${version}";
-    hash = "sha256-Q2Y5ErcfhLChi9Wezn8+7eNXYX2UXW1fBOqEclmgzOo=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ fuse pcre sqlite ];
-
-  patches = [ ./fusermount-setuid.patch ];
-
-  configurePhase = ''
-    substituteInPlace  src/tup/link.sh --replace '`git describe' '`echo ${version}'
-
-    for f in Tupfile Tuprules.tup src/tup/server/Tupfile build.sh; do
-      substituteInPlace "$f" \
-        --replace "pkg-config"  "${stdenv.cc.targetPrefix}pkg-config" \
-        --replace "pcre-config" "${stdenv.cc.targetPrefix}pkg-config libpcre"
-    done
-
-    cat << EOF > tup.config
-    CONFIG_CC=${stdenv.cc.targetPrefix}cc
-    CONFIG_AR=${stdenv.cc.targetPrefix}ar
-    CONFIG_TUP_USE_SYSTEM_SQLITE=y
-    EOF
-  '';
-
-  # Regular tup builds require fusermount to have suid, which nix cannot
-  # currently provide in a build environment, so we bootstrap and use 'tup
-  # generate' instead
-  buildPhase = ''
-    runHook preBuild
-    ./build.sh
-    ./build/tup init
-    ./build/tup generate script.sh
-    ./script.sh
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D tup -t $bin/bin/
-    install -D tup.1 -t $man/share/man/man1/
-    runHook postInstall
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  meta = with lib; {
-    description = "A fast, file-based build system";
-    longDescription = ''
-      Tup is a file-based build system for Linux, OSX, and Windows. It inputs a list
-      of file changes and a directed acyclic graph (DAG), then processes the DAG to
-      execute the appropriate commands required to update dependent files. Updates are
-      performed with very little overhead since tup implements powerful build
-      algorithms to avoid doing unnecessary work. This means you can stay focused on
-      your project rather than on your build system.
-    '';
-    homepage = "https://gittup.org/tup/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ ehmry ];
-    platforms = platforms.unix;
-
-    # TODO: Remove once nixpkgs uses newer SDKs that supports '*at' functions.
-    # Probably MacOS SDK 10.13 or later. Check the current version in
-    # ../../../../os-specific/darwin/apple-sdk/default.nix
-    #
-    # https://github.com/gittup/tup/commit/3697c74
-    broken = stdenv.isDarwin;
-  };
-}
diff --git a/pkgs/development/tools/build-managers/tup/fusermount-setuid.patch b/pkgs/development/tools/build-managers/tup/fusermount-setuid.patch
deleted file mode 100644
index 34b77ab8659a..000000000000
--- a/pkgs/development/tools/build-managers/tup/fusermount-setuid.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-# Tup needs a setuid fusermount which may be outside $PATH.
-
-diff --git a/src/tup/server/fuse_server.c b/src/tup/server/fuse_server.c
-index d4ab648d..2dc9294b 100644
---- a/src/tup/server/fuse_server.c
-+++ b/src/tup/server/fuse_server.c
-@@ -105,16 +105,21 @@ static void *fuse_thread(void *arg)
- #if defined(__linux__)
- static int os_unmount(void)
- {
--	int rc;
- #ifdef FUSE3
--	rc = system("fusermount3 -u -z " TUP_MNT);
-+#define FUSERMOUNT "fusermount3"
- #else
--	rc = system("fusermount -u -z " TUP_MNT);
-+#define FUSERMOUNT "fusermount"
- #endif
-+	int rc;
-+	const char *cmd = (access("/run/wrappers/bin/" FUSERMOUNT, X_OK) == 0)
-+		? "/run/wrappers/bin/" FUSERMOUNT " -u -z " TUP_MNT
-+		: FUSERMOUNT " -u -z " TUP_MNT;
-+	rc = system(cmd);
- 	if(rc == -1) {
- 		perror("system");
- 	}
- 	return rc;
-+#undef FUSERMOUNT
- }
- #elif defined(__APPLE__)
- static int os_unmount(void)
diff --git a/pkgs/development/tools/build-managers/tup/setup-hook.sh b/pkgs/development/tools/build-managers/tup/setup-hook.sh
deleted file mode 100644
index 6116e207ac43..000000000000
--- a/pkgs/development/tools/build-managers/tup/setup-hook.sh
+++ /dev/null
@@ -1,44 +0,0 @@
-#!/bin/sh
-
-tupConfigurePhase() {
-    runHook preConfigure
-
-    echo -n CONFIG_TUP_ARCH= >> tup.config
-    case "$system" in
-    "i686-*")      echo i386 >> tup.config;;
-    "x86_64-*")    echo x86_64 >> tup.config;;
-    "powerpc-*")   echo powerpc >> tup.config;;
-    "powerpc64-*") echo powerpc64 >> tup.config;;
-    "ia64-*")      echo ia64 >> tup.config;;
-    "alpha-*")     echo alpha >> tup.config;;
-    "sparc-*")     echo sparc >> tup.config;;
-    "aarch64-*")   echo arm64 >> tup.config;;
-    "arm*")        echo arm >> tup.config;;
-    esac
-
-    echo "${tupConfig-}" >> tup.config
-
-    tup init
-    tup generate --verbose tupBuild.sh
-
-    runHook postConfigure
-}
-
-if [ -z "${dontUseTupConfigure-}" -a -z "${configurePhase-}" ]; then
-    configurePhase=tupConfigurePhase
-fi
-
-
-tupBuildPhase() {
-    runHook preBuild
-
-    pushd .
-    ./tupBuild.sh
-    popd
-
-    runHook postBuild
-}
-
-if [ -z "${dontUseTupBuild-}" -a -z "${buildPhase-}" ]; then
-    buildPhase=tupBuildPhase
-fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a5a6f9df840..f9524af16286 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41258,8 +41258,6 @@ with pkgs;
 
   tp-auto-kbbl = callPackage ../tools/system/tp-auto-kbbl { };
 
-  tup = callPackage ../development/tools/build-managers/tup { };
-
   turtle-build = callPackage ../development/tools/build-managers/turtle-build { };
 
   tusk = callPackage ../applications/office/tusk { };
