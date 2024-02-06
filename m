From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ccache: move to pkgs/by-name
Date: Tue, 06 Feb 2024 15:57:33 +0000
Message-ID: <286762.patch.1bbad171d047@nixpkgs.nixlore.dev>
In-Reply-To: <286762@nixpkgs.nixlore.dev>
References: <286762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286762/commits/1bbad171d047923009063a517e52e0075c0566ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/fix-objdump-path.patch |  29 ++++
 pkgs/by-name/cc/ccache/package.nix            | 142 ++++++++++++++++++
 .../development/tools/misc/ccache/default.nix | 142 ------------------
 .../tools/misc/ccache/fix-objdump-path.patch  |  29 ----
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 171 insertions(+), 173 deletions(-)
 create mode 100644 pkgs/by-name/cc/ccache/fix-objdump-path.patch
 create mode 100644 pkgs/by-name/cc/ccache/package.nix
 delete mode 100644 pkgs/development/tools/misc/ccache/default.nix
 delete mode 100644 pkgs/development/tools/misc/ccache/fix-objdump-path.patch

diff --git a/pkgs/by-name/cc/ccache/fix-objdump-path.patch b/pkgs/by-name/cc/ccache/fix-objdump-path.patch
new file mode 100644
index 000000000000..04c431aafb74
--- /dev/null
+++ b/pkgs/by-name/cc/ccache/fix-objdump-path.patch
@@ -0,0 +1,29 @@
+diff --git a/test/run b/test/run
+index 43a57312..398be8d8 100755
+--- a/test/run
++++ b/test/run
+@@ -148,21 +148,17 @@ file_size() {
+ objdump_cmd() {
+     local file="$1"
+ 
+-    if $HOST_OS_APPLE; then
+-        xcrun dwarfdump -r 0 "$file"
+-    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
++    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
+         # For some reason objdump only shows the basename of the file, so fall
+         # back to brute force and ignorance.
+         strings "$1"
+     else
+-        objdump -W "$file"
++        @objdump@ -W "$file"
+     fi
+ }
+ 
+ objdump_grep_cmd() {
+-    if $HOST_OS_APPLE; then
+-        grep -Fq "\"$1\""
+-    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
++    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
+         grep -Fq "$1"
+     else
+         grep -Fq ": $1"
diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
new file mode 100644
index 000000000000..fe6e49dfad0e
--- /dev/null
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -0,0 +1,142 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, substituteAll
+, binutils
+, asciidoctor
+, cmake
+, perl
+, zstd
+, bashInteractive
+, xcodebuild
+, makeWrapper
+, nix-update-script
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ccache";
+  version = "4.9";
+
+  src = fetchFromGitHub {
+    owner = "ccache";
+    repo = "ccache";
+    rev = "refs/tags/v${finalAttrs.version}";
+    sha256 = "sha256-/R9ReX1l3okUuVD93IdomoaBTYdKvuIuggyk0sJoYmg=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  patches = [
+    # When building for Darwin, test/run uses dwarfdump, whereas on
+    # Linux it uses objdump. We don't have dwarfdump packaged for
+    # Darwin, so this patch updates the test to also use objdump on
+    # Darwin.
+    # Additionally, when cross compiling, the correct target prefix
+    # needs to be set.
+    (substituteAll {
+      src = ./fix-objdump-path.patch;
+      objdump = "${binutils.bintools}/bin/${binutils.targetPrefix}objdump";
+    })
+  ];
+
+  nativeBuildInputs = [ asciidoctor cmake perl ];
+  buildInputs = [ zstd ];
+
+  cmakeFlags = [
+    # Build system does not autodetect redis library presence.
+    # Requires explicit flag.
+    "-DREDIS_STORAGE_BACKEND=OFF"
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    # test/run requires the compgen function which is available in
+    # bashInteractive, but not bash.
+    bashInteractive
+  ] ++ lib.optional stdenv.isDarwin xcodebuild;
+
+  checkPhase =
+    let
+      badTests = [
+        "test.trim_dir" # flaky on hydra (possibly filesystem-specific?)
+      ] ++ lib.optionals stdenv.isDarwin [
+        "test.basedir"
+        "test.fileclone" # flaky on hydra (possibly filesystem-specific?)
+        "test.multi_arch"
+        "test.nocpp2"
+      ];
+    in
+    ''
+      runHook preCheck
+      export HOME=$(mktemp -d)
+      ctest --output-on-failure -E '^(${lib.concatStringsSep "|" badTests})$'
+      runHook postCheck
+    '';
+
+  passthru = {
+    # A derivation that provides gcc and g++ commands, but that
+    # will end up calling ccache for the given cacheDir
+    links = { unwrappedCC, extraConfig }: stdenv.mkDerivation {
+      pname = "ccache-links";
+      inherit (finalAttrs) version;
+      passthru = {
+        isClang = unwrappedCC.isClang or false;
+        isGNU = unwrappedCC.isGNU or false;
+        isCcache = true;
+      };
+      inherit (unwrappedCC) lib;
+      nativeBuildInputs = [ makeWrapper ];
+      # Unwrapped clang does not have a targetPrefix because it is multi-target
+      # target is decided with argv0.
+      buildCommand = let
+        targetPrefix = if unwrappedCC.isClang or false
+          then
+            ""
+          else
+            (lib.optionalString (unwrappedCC ? targetConfig && unwrappedCC.targetConfig != null && unwrappedCC.targetConfig != "") "${unwrappedCC.targetConfig}-");
+      in ''
+        mkdir -p $out/bin
+
+        wrap() {
+          local cname="${targetPrefix}$1"
+          if [ -x "${unwrappedCC}/bin/$cname" ]; then
+            makeWrapper ${finalAttrs.finalPackage}/bin/ccache $out/bin/$cname \
+              --run ${lib.escapeShellArg extraConfig} \
+              --add-flags ${unwrappedCC}/bin/$cname
+          fi
+        }
+
+        wrap cc
+        wrap c++
+        wrap gcc
+        wrap g++
+        wrap clang
+        wrap clang++
+
+        for executable in $(ls ${unwrappedCC}/bin); do
+          if [ ! -x "$out/bin/$executable" ]; then
+            ln -s ${unwrappedCC}/bin/$executable $out/bin/$executable
+          fi
+        done
+        for file in $(ls ${unwrappedCC} | grep -vw bin); do
+          ln -s ${unwrappedCC}/$file $out/$file
+        done
+      '';
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Compiler cache for fast recompilation of C/C++ code";
+    homepage = "https://ccache.dev";
+    downloadPage = "https://ccache.dev/download.html";
+    changelog = "https://ccache.dev/releasenotes.html#_ccache_${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }";
+    license = licenses.gpl3Plus;
+    mainProgram = "ccache";
+    maintainers = with maintainers; [ kira-bruneau r-burns ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
deleted file mode 100644
index fe6e49dfad0e..000000000000
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, substituteAll
-, binutils
-, asciidoctor
-, cmake
-, perl
-, zstd
-, bashInteractive
-, xcodebuild
-, makeWrapper
-, nix-update-script
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ccache";
-  version = "4.9";
-
-  src = fetchFromGitHub {
-    owner = "ccache";
-    repo = "ccache";
-    rev = "refs/tags/v${finalAttrs.version}";
-    sha256 = "sha256-/R9ReX1l3okUuVD93IdomoaBTYdKvuIuggyk0sJoYmg=";
-  };
-
-  outputs = [ "out" "man" ];
-
-  patches = [
-    # When building for Darwin, test/run uses dwarfdump, whereas on
-    # Linux it uses objdump. We don't have dwarfdump packaged for
-    # Darwin, so this patch updates the test to also use objdump on
-    # Darwin.
-    # Additionally, when cross compiling, the correct target prefix
-    # needs to be set.
-    (substituteAll {
-      src = ./fix-objdump-path.patch;
-      objdump = "${binutils.bintools}/bin/${binutils.targetPrefix}objdump";
-    })
-  ];
-
-  nativeBuildInputs = [ asciidoctor cmake perl ];
-  buildInputs = [ zstd ];
-
-  cmakeFlags = [
-    # Build system does not autodetect redis library presence.
-    # Requires explicit flag.
-    "-DREDIS_STORAGE_BACKEND=OFF"
-  ];
-
-  doCheck = true;
-  nativeCheckInputs = [
-    # test/run requires the compgen function which is available in
-    # bashInteractive, but not bash.
-    bashInteractive
-  ] ++ lib.optional stdenv.isDarwin xcodebuild;
-
-  checkPhase =
-    let
-      badTests = [
-        "test.trim_dir" # flaky on hydra (possibly filesystem-specific?)
-      ] ++ lib.optionals stdenv.isDarwin [
-        "test.basedir"
-        "test.fileclone" # flaky on hydra (possibly filesystem-specific?)
-        "test.multi_arch"
-        "test.nocpp2"
-      ];
-    in
-    ''
-      runHook preCheck
-      export HOME=$(mktemp -d)
-      ctest --output-on-failure -E '^(${lib.concatStringsSep "|" badTests})$'
-      runHook postCheck
-    '';
-
-  passthru = {
-    # A derivation that provides gcc and g++ commands, but that
-    # will end up calling ccache for the given cacheDir
-    links = { unwrappedCC, extraConfig }: stdenv.mkDerivation {
-      pname = "ccache-links";
-      inherit (finalAttrs) version;
-      passthru = {
-        isClang = unwrappedCC.isClang or false;
-        isGNU = unwrappedCC.isGNU or false;
-        isCcache = true;
-      };
-      inherit (unwrappedCC) lib;
-      nativeBuildInputs = [ makeWrapper ];
-      # Unwrapped clang does not have a targetPrefix because it is multi-target
-      # target is decided with argv0.
-      buildCommand = let
-        targetPrefix = if unwrappedCC.isClang or false
-          then
-            ""
-          else
-            (lib.optionalString (unwrappedCC ? targetConfig && unwrappedCC.targetConfig != null && unwrappedCC.targetConfig != "") "${unwrappedCC.targetConfig}-");
-      in ''
-        mkdir -p $out/bin
-
-        wrap() {
-          local cname="${targetPrefix}$1"
-          if [ -x "${unwrappedCC}/bin/$cname" ]; then
-            makeWrapper ${finalAttrs.finalPackage}/bin/ccache $out/bin/$cname \
-              --run ${lib.escapeShellArg extraConfig} \
-              --add-flags ${unwrappedCC}/bin/$cname
-          fi
-        }
-
-        wrap cc
-        wrap c++
-        wrap gcc
-        wrap g++
-        wrap clang
-        wrap clang++
-
-        for executable in $(ls ${unwrappedCC}/bin); do
-          if [ ! -x "$out/bin/$executable" ]; then
-            ln -s ${unwrappedCC}/bin/$executable $out/bin/$executable
-          fi
-        done
-        for file in $(ls ${unwrappedCC} | grep -vw bin); do
-          ln -s ${unwrappedCC}/$file $out/$file
-        done
-      '';
-    };
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Compiler cache for fast recompilation of C/C++ code";
-    homepage = "https://ccache.dev";
-    downloadPage = "https://ccache.dev/download.html";
-    changelog = "https://ccache.dev/releasenotes.html#_ccache_${
-      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }";
-    license = licenses.gpl3Plus;
-    mainProgram = "ccache";
-    maintainers = with maintainers; [ kira-bruneau r-burns ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/development/tools/misc/ccache/fix-objdump-path.patch b/pkgs/development/tools/misc/ccache/fix-objdump-path.patch
deleted file mode 100644
index 04c431aafb74..000000000000
--- a/pkgs/development/tools/misc/ccache/fix-objdump-path.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/test/run b/test/run
-index 43a57312..398be8d8 100755
---- a/test/run
-+++ b/test/run
-@@ -148,21 +148,17 @@ file_size() {
- objdump_cmd() {
-     local file="$1"
- 
--    if $HOST_OS_APPLE; then
--        xcrun dwarfdump -r 0 "$file"
--    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-+    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-         # For some reason objdump only shows the basename of the file, so fall
-         # back to brute force and ignorance.
-         strings "$1"
-     else
--        objdump -W "$file"
-+        @objdump@ -W "$file"
-     fi
- }
- 
- objdump_grep_cmd() {
--    if $HOST_OS_APPLE; then
--        grep -Fq "\"$1\""
--    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-+    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-         grep -Fq "$1"
-     else
-         grep -Fq ": $1"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae1ddbfdd6f9..057fb8533713 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18667,8 +18667,6 @@ with pkgs;
 
   cc-tool = callPackage ../development/embedded/cc-tool { };
 
-  ccache = callPackage ../development/tools/misc/ccache { };
-
   # Wrapper that works as gcc or g++
   # It can be used by setting in nixpkgs config like this, for example:
   #    replaceStdenv = { pkgs }: pkgs.ccacheStdenv;
