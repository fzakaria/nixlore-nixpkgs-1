From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/74] metis: add CMake package-config (upstream ships none)
Date: Fri, 30 May 2025 06:59:46 +0000
Message-ID: <412266.patch.817d5fe6255c@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/817d5fe6255ceebdf3bd041a6d51a9990f2c2bb6
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream METIS only does a bare install(TARGETS metis ...) with no
install(EXPORT ...) and no Config.cmake of any kind, so
find_package(METIS) can't locate it from any consumer. Add a
hand-written metis-config.cmake/metis-config-version.cmake exporting a
METIS::METIS imported target, including the -lm link requirement that
upstream's own programs/CMakeLists.txt relies on callers to supply.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../me/metis/cmake/MetisConfig.cmake.in       | 24 +++++++++++++++
 .../metis/cmake/MetisConfigVersion.cmake.in   | 10 +++++++
 pkgs/by-name/me/metis/package.nix             | 29 +++++++++++++++++++
 3 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in
 create mode 100644 pkgs/by-name/me/metis/cmake/MetisConfigVersion.cmake.in

diff --git a/pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in b/pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in
new file mode 100644
index 000000000000..c264f932d4da
--- /dev/null
+++ b/pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in
@@ -0,0 +1,24 @@
+# METIS does not export any CMake package-config file on its own (its
+# CMakeLists.txt only does a bare `install(TARGETS metis ...)`, with no
+# `install(EXPORT ...)` and no generated/hand-written Config file at all), so
+# this is hand-written here to describe the library/headers this derivation
+# already installs, as an IMPORTED target consumers can `find_package(METIS)`
+# against. The paths below are substituted (by `substitute`, at build time)
+# with this derivation's own install prefix and the actual suffix of the
+# library that was built (shared vs. static), so this isn't relocatable, but
+# it doesn't need to be: it only ever describes this exact build's own
+# outputs.
+
+if(NOT TARGET METIS::METIS)
+  add_library(METIS::METIS UNKNOWN IMPORTED)
+  set_target_properties(METIS::METIS PROPERTIES
+    IMPORTED_LOCATION "@out@/lib/libmetis@libSuffix@"
+    INTERFACE_INCLUDE_DIRECTORIES "@out@/include"
+    # METIS' own programs/CMakeLists.txt links its executables against
+    # `metis GKlib m`, i.e. libmetis itself relies on its caller to also
+    # supply libm (it doesn't record that dependency on itself, e.g. via its
+    # own DT_NEEDED when built shared), so this exported target needs to
+    # carry that same transitive requirement for consumers to link cleanly.
+    INTERFACE_LINK_LIBRARIES "m"
+  )
+endif()
diff --git a/pkgs/by-name/me/metis/cmake/MetisConfigVersion.cmake.in b/pkgs/by-name/me/metis/cmake/MetisConfigVersion.cmake.in
new file mode 100644
index 000000000000..be882b6ebe26
--- /dev/null
+++ b/pkgs/by-name/me/metis/cmake/MetisConfigVersion.cmake.in
@@ -0,0 +1,10 @@
+set(PACKAGE_VERSION "@version@")
+
+if(PACKAGE_VERSION VERSION_LESS PACKAGE_FIND_VERSION)
+  set(PACKAGE_VERSION_COMPATIBLE FALSE)
+else()
+  set(PACKAGE_VERSION_COMPATIBLE TRUE)
+  if(PACKAGE_VERSION STREQUAL PACKAGE_FIND_VERSION)
+    set(PACKAGE_VERSION_EXACT TRUE)
+  endif()
+endif()
diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
index eb9896e4f71d..dd301cd6d479 100644
--- a/pkgs/by-name/me/metis/package.nix
+++ b/pkgs/by-name/me/metis/package.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "metis";
   version = "5.2.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
   src = fetchFromGitHub {
     owner = "KarypisLab";
     repo = "METIS";
@@ -46,6 +50,31 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SHARED" (!stdenv.hostPlatform.isStatic))
   ];
 
+  # Upstream's own CMakeLists.txt never exports a CMake package-config file
+  # (just a bare `install(TARGETS metis ...)`, no `install(EXPORT ...)` and
+  # no Config.cmake of any kind), so `find_package(METIS)` can't find this
+  # package from any consumer. Write one by hand describing the library and
+  # headers this derivation already installs, as a `METIS::METIS` imported
+  # target (the name/case consumers like symforce look for).
+  postInstall =
+    let
+      libSuffix =
+        if !stdenv.hostPlatform.isStatic then
+          stdenv.hostPlatform.extensions.sharedLibrary
+        else
+          stdenv.hostPlatform.extensions.staticLibrary;
+    in
+    ''
+      mkdir -p $out/lib/cmake/metis
+
+      substitute ${./cmake/MetisConfig.cmake.in} $out/lib/cmake/metis/metis-config.cmake \
+        --subst-var out \
+        --subst-var-by libSuffix "${libSuffix}"
+
+      substitute ${./cmake/MetisConfigVersion.cmake.in} $out/lib/cmake/metis/metis-config-version.cmake \
+        --subst-var-by version "${finalAttrs.version}"
+    '';
+
   meta = {
     description = "Serial graph partitioning and fill-reducing matrix ordering";
     homepage = "https://github.com/KarypisLab/METIS";
