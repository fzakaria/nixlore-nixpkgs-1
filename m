From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/74] json11, picojson: init, standalone CMake packages
Date: Fri, 30 May 2025 07:00:26 +0000
Message-ID: <412266.patch.e1b6b5be32e7@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/e1b6b5be32e79088577acf09b40e088db58169df
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

json11 (Dropbox's tiny JSON library) and picojson (tristanpenman's
continuation fork of kazuho/picojson - genuinely diverges from
upstream, diffed against every tag through v1.3.0, so packaged
separately rather than aliased) were previously only vendored inline
inside valijson's test suite. Package both properly: real CMake
build + install for json11 (fixing a real missing <cstdint> bug along
the way, surfaced by newer libstdc++), a plain header install for
picojson (header-only, no build system upstream), and a hand-written
CMake package-config for each since neither exports one upstream.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../js/json11/cmake/json11Config.cmake.in     |  7 ++
 .../js/json11/missing-cstdint-include.patch   | 12 ++++
 pkgs/by-name/js/json11/package.nix            | 72 +++++++++++++++++++
 .../pi/picojson/cmake/picojsonConfig.cmake.in |  4 ++
 pkgs/by-name/pi/picojson/package.nix          | 52 ++++++++++++++
 5 files changed, 147 insertions(+)
 create mode 100644 pkgs/by-name/js/json11/cmake/json11Config.cmake.in
 create mode 100644 pkgs/by-name/js/json11/missing-cstdint-include.patch
 create mode 100644 pkgs/by-name/js/json11/package.nix
 create mode 100644 pkgs/by-name/pi/picojson/cmake/picojsonConfig.cmake.in
 create mode 100644 pkgs/by-name/pi/picojson/package.nix

diff --git a/pkgs/by-name/js/json11/cmake/json11Config.cmake.in b/pkgs/by-name/js/json11/cmake/json11Config.cmake.in
new file mode 100644
index 000000000000..fce417276da5
--- /dev/null
+++ b/pkgs/by-name/js/json11/cmake/json11Config.cmake.in
@@ -0,0 +1,7 @@
+if(NOT TARGET json11::json11)
+    add_library(json11::json11 UNKNOWN IMPORTED)
+    set_target_properties(json11::json11 PROPERTIES
+        IMPORTED_LOCATION "@out@/lib/libjson11@libSuffix@"
+        INTERFACE_INCLUDE_DIRECTORIES "@out@/include"
+    )
+endif()
diff --git a/pkgs/by-name/js/json11/missing-cstdint-include.patch b/pkgs/by-name/js/json11/missing-cstdint-include.patch
new file mode 100644
index 000000000000..490eb238fb9a
--- /dev/null
+++ b/pkgs/by-name/js/json11/missing-cstdint-include.patch
@@ -0,0 +1,12 @@
+diff --git a/json11.cpp b/json11.cpp
+index 88024e9..32dfa36 100644
+--- a/json11.cpp
++++ b/json11.cpp
+@@ -24,6 +24,7 @@
+ #include <cmath>
+ #include <cstdlib>
+ #include <cstdio>
++#include <cstdint>
+ #include <limits>
+ 
+ namespace json11 {
diff --git a/pkgs/by-name/js/json11/package.nix b/pkgs/by-name/js/json11/package.nix
new file mode 100644
index 000000000000..8467d491880e
--- /dev/null
+++ b/pkgs/by-name/js/json11/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "json11";
+  version = "0-unstable-2021-01-04";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "dropbox";
+    repo = "json11";
+    rev = "2df9473fb3605980db55ecddf34392a2e832ad35";
+    hash = "sha256-NHWlkCz6PpBN7FNluVm64GYfjAV25BPjZWkRERtVsGg=";
+  };
+
+  # json11.cpp uses uint8_t without including <cstdint>, relying on it being
+  # pulled in transitively - no longer true with newer libstdc++. TODO: Upstream.
+  patches = [ ./missing-cstdint-include.patch ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "JSON11_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  doCheck = true;
+
+  # json11_test is built (JSON11_BUILD_TESTS) but never registered via
+  # add_test() upstream, so there's nothing for ctest to run.
+  checkPhase = ''
+    runHook preCheck
+    ./json11_test
+    runHook postCheck
+  '';
+
+  # Upstream's own CMakeLists.txt installs the library/header but exports no
+  # CMake package-config (find_package() consumers, e.g. valijson, need one).
+  postInstall =
+    let
+      libSuffix =
+        if !stdenv.hostPlatform.isStatic then
+          stdenv.hostPlatform.extensions.sharedLibrary
+        else
+          stdenv.hostPlatform.extensions.staticLibrary;
+    in
+    ''
+      mkdir -p $out/lib/cmake/json11
+      substitute ${./cmake/json11Config.cmake.in} $out/lib/cmake/json11/json11-config.cmake \
+        --subst-var out \
+        --subst-var-by libSuffix "${libSuffix}"
+    '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Tiny JSON library for C++11";
+    homepage = "https://github.com/dropbox/json11";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
diff --git a/pkgs/by-name/pi/picojson/cmake/picojsonConfig.cmake.in b/pkgs/by-name/pi/picojson/cmake/picojsonConfig.cmake.in
new file mode 100644
index 000000000000..f366da5284bb
--- /dev/null
+++ b/pkgs/by-name/pi/picojson/cmake/picojsonConfig.cmake.in
@@ -0,0 +1,4 @@
+add_library(picojson::picojson INTERFACE IMPORTED)
+set_target_properties(picojson::picojson PROPERTIES
+    INTERFACE_INCLUDE_DIRECTORIES "@out@/include"
+)
diff --git a/pkgs/by-name/pi/picojson/package.nix b/pkgs/by-name/pi/picojson/package.nix
new file mode 100644
index 000000000000..1a6bda8fc02b
--- /dev/null
+++ b/pkgs/by-name/pi/picojson/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "picojson";
+  version = "0-unstable-2022-12-19";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "tristanpenman";
+    repo = "picojson";
+    rev = "9dfda04e89c28a9e602ce9ef626dd9b6acbc6e60";
+    hash = "sha256-rJXvTKqLg0a3YKpMCmQ3JalrHdKUnV+4dsSrariitkE=";
+  };
+
+  # Header-only; upstream's own Makefile only installs the header, and ships
+  # no CMake config of any kind (find_package() consumers, e.g. valijson,
+  # need one).
+  dontBuild = true;
+
+  doCheck = true;
+  checkTarget = "check";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 picojson.h -t $out/include
+
+    mkdir -p $out/lib/cmake/picojson
+    substitute ${./cmake/picojsonConfig.cmake.in} $out/lib/cmake/picojson/picojson-config.cmake \
+      --subst-var out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "tristanpenman's continuation fork of kazuho/picojson, a single-header C++ JSON parser/serializer";
+    homepage = "https://github.com/tristanpenman/picojson";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
