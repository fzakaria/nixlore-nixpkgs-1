From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jq: migrate to by-name
Date: Sun, 01 Sep 2024 19:35:17 +0000
Message-ID: <338880.patch.75000c10a64a@nixpkgs.nixlore.dev>
In-Reply-To: <338880@nixpkgs.nixlore.dev>
References: <338880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338880/commits/75000c10a64a8cb4d641fd8e3bf4981606ef355e
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jq/package.nix        | 89 +++++++++++++++++++++++++++
 pkgs/development/tools/jq/default.nix | 89 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 89 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/jq/jq/package.nix
 delete mode 100644 pkgs/development/tools/jq/default.nix

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
new file mode 100644
index 000000000000..1443ca78371a
--- /dev/null
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -0,0 +1,89 @@
+{ lib
+, stdenv
+, fetchurl
+, removeReferencesTo
+, autoreconfHook
+, bison
+, onigurumaSupport ? true
+, oniguruma
+}:
+
+stdenv.mkDerivation rec {
+  pname = "jq";
+  version = "1.7.1";
+
+  # Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages
+  src = fetchurl {
+    url = "https://github.com/jqlang/jq/releases/download/jq-${version}/jq-${version}.tar.gz";
+    hash = "sha256-R4ycoSn9LjRD/icxS0VeIR4NjGC8j/ffcDhz3u7lgMI=";
+  };
+
+  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
+
+  # https://github.com/jqlang/jq/issues/2871
+  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+    substituteInPlace Makefile.am --replace-fail "tests/mantest" "" --replace-fail "tests/optionaltest" ""
+  '';
+
+  # Upstream script that writes the version that's eventually compiled
+  # and printed in `jq --help` relies on a .git directory which our src
+  # doesn't keep.
+  preConfigure = ''
+    echo "#!/bin/sh" > scripts/version
+    echo "echo ${version}" >> scripts/version
+    patchShebangs scripts/version
+  '';
+
+  # paranoid mode: make sure we never use vendored version of oniguruma
+  # Note: it must be run after automake, or automake will complain
+  preBuild = ''
+    rm -r ./modules/oniguruma
+  '';
+
+  buildInputs = lib.optionals onigurumaSupport [ oniguruma ];
+  nativeBuildInputs = [ removeReferencesTo autoreconfHook bison ];
+
+  # Darwin requires _REENTRANT be defined to use functions like `lgamma_r`.
+  # Otherwise, configure will detect that they’re in libm, but the build will fail
+  # with clang 16+ due to calls to undeclared functions.
+  # This is fixed upstream and can be removed once jq is updated (to 1.7 or an unstable release).
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
+    "-D_REENTRANT=1"
+    "-D_DARWIN_C_SOURCE=1"
+  ]);
+
+  configureFlags = [
+    "--bindir=\${bin}/bin"
+    "--sbindir=\${bin}/bin"
+    "--datadir=\${doc}/share"
+    "--mandir=\${man}/share/man"
+  ] ++ lib.optional (!onigurumaSupport) "--with-oniguruma=no"
+  # jq is linked to libjq:
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
+
+  # Break the dependency cycle: $dev refers to $bin via propagated-build-outputs, and
+  # $bin refers to $dev because of https://github.com/jqlang/jq/commit/583e4a27188a2db097dd043dd203b9c106bba100
+  postFixup = ''
+    remove-references-to -t "$dev" "$bin/bin/jq"
+  '';
+
+  doInstallCheck = true;
+  installCheckTarget = "check";
+
+  postInstallCheck = ''
+    $bin/bin/jq --help >/dev/null
+    $bin/bin/jq -r '.values[1]' <<< '{"values":["hello","world"]}' | grep '^world$' > /dev/null
+  '';
+
+  passthru = { inherit onigurumaSupport; };
+
+  meta = with lib; {
+    description = "Lightweight and flexible command-line JSON processor";
+    homepage = "https://jqlang.github.io/jq/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ raskin artturin ncfavier ];
+    platforms = platforms.unix;
+    downloadPage = "https://jqlang.github.io/jq/download/";
+    mainProgram = "jq";
+  };
+}
diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
deleted file mode 100644
index 1443ca78371a..000000000000
--- a/pkgs/development/tools/jq/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, removeReferencesTo
-, autoreconfHook
-, bison
-, onigurumaSupport ? true
-, oniguruma
-}:
-
-stdenv.mkDerivation rec {
-  pname = "jq";
-  version = "1.7.1";
-
-  # Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages
-  src = fetchurl {
-    url = "https://github.com/jqlang/jq/releases/download/jq-${version}/jq-${version}.tar.gz";
-    hash = "sha256-R4ycoSn9LjRD/icxS0VeIR4NjGC8j/ffcDhz3u7lgMI=";
-  };
-
-  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
-
-  # https://github.com/jqlang/jq/issues/2871
-  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-    substituteInPlace Makefile.am --replace-fail "tests/mantest" "" --replace-fail "tests/optionaltest" ""
-  '';
-
-  # Upstream script that writes the version that's eventually compiled
-  # and printed in `jq --help` relies on a .git directory which our src
-  # doesn't keep.
-  preConfigure = ''
-    echo "#!/bin/sh" > scripts/version
-    echo "echo ${version}" >> scripts/version
-    patchShebangs scripts/version
-  '';
-
-  # paranoid mode: make sure we never use vendored version of oniguruma
-  # Note: it must be run after automake, or automake will complain
-  preBuild = ''
-    rm -r ./modules/oniguruma
-  '';
-
-  buildInputs = lib.optionals onigurumaSupport [ oniguruma ];
-  nativeBuildInputs = [ removeReferencesTo autoreconfHook bison ];
-
-  # Darwin requires _REENTRANT be defined to use functions like `lgamma_r`.
-  # Otherwise, configure will detect that they’re in libm, but the build will fail
-  # with clang 16+ due to calls to undeclared functions.
-  # This is fixed upstream and can be removed once jq is updated (to 1.7 or an unstable release).
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
-    "-D_REENTRANT=1"
-    "-D_DARWIN_C_SOURCE=1"
-  ]);
-
-  configureFlags = [
-    "--bindir=\${bin}/bin"
-    "--sbindir=\${bin}/bin"
-    "--datadir=\${doc}/share"
-    "--mandir=\${man}/share/man"
-  ] ++ lib.optional (!onigurumaSupport) "--with-oniguruma=no"
-  # jq is linked to libjq:
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
-
-  # Break the dependency cycle: $dev refers to $bin via propagated-build-outputs, and
-  # $bin refers to $dev because of https://github.com/jqlang/jq/commit/583e4a27188a2db097dd043dd203b9c106bba100
-  postFixup = ''
-    remove-references-to -t "$dev" "$bin/bin/jq"
-  '';
-
-  doInstallCheck = true;
-  installCheckTarget = "check";
-
-  postInstallCheck = ''
-    $bin/bin/jq --help >/dev/null
-    $bin/bin/jq -r '.values[1]' <<< '{"values":["hello","world"]}' | grep '^world$' > /dev/null
-  '';
-
-  passthru = { inherit onigurumaSupport; };
-
-  meta = with lib; {
-    description = "Lightweight and flexible command-line JSON processor";
-    homepage = "https://jqlang.github.io/jq/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ raskin artturin ncfavier ];
-    platforms = platforms.unix;
-    downloadPage = "https://jqlang.github.io/jq/download/";
-    mainProgram = "jq";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4374c589db4c..938fe5f6c8d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8936,8 +8936,6 @@ with pkgs;
 
   jpylyzer = with python3Packages; toPythonApplication jpylyzer;
 
-  jq = callPackage ../development/tools/jq { };
-
   jiq = callPackage ../development/tools/misc/jiq { };
 
   jql = callPackage ../development/tools/jql { };
