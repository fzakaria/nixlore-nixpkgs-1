From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeromq: fix static, pkgConfigModules, move to by-name
Date: Sat, 19 Oct 2024 10:46:39 +0000
Message-ID: <349742.patch.82d4f699252a@nixpkgs.nixlore.dev>
In-Reply-To: <349742@nixpkgs.nixlore.dev>
References: <349742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349742/commits/82d4f699252a542b44e47e82524847165e4df6a5
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeromq/package.nix        | 100 ++++++++++++++++++++++
 pkgs/development/libraries/zeromq/4.x.nix |  96 ---------------------
 pkgs/top-level/aliases.nix                |   1 +
 pkgs/top-level/all-packages.nix           |   3 -
 4 files changed, 101 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/ze/zeromq/package.nix
 delete mode 100644 pkgs/development/libraries/zeromq/4.x.nix

diff --git a/pkgs/by-name/ze/zeromq/package.nix b/pkgs/by-name/ze/zeromq/package.nix
new file mode 100644
index 000000000000..845aef375bc5
--- /dev/null
+++ b/pkgs/by-name/ze/zeromq/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libsodium,
+  asciidoc,
+  xmlto,
+  enableDrafts ? false,
+  # for passthru.tests
+  azmq,
+  cppzmq,
+  czmq,
+  zmqpp,
+  ffmpeg,
+  python3,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zeromq";
+  version = "4.3.5";
+
+  src = fetchFromGitHub {
+    owner = "zeromq";
+    repo = "libzmq";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-q2h5y0Asad+fGB9haO4Vg7a1ffO2JSb7czzlhmT3VmI=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    asciidoc
+    xmlto
+  ];
+
+  buildInputs = [ libsodium ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "ENABLE_CURVE" true)
+    (lib.cmakeBool "ENABLE_DRAFTS" enableDrafts)
+    (lib.cmakeBool "WITH_LIBSODIUM" true)
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace '$'{prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
+      --replace '$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
+  '';
+
+  postBuild = ''
+    # From https://gitlab.archlinux.org/archlinux/packaging/packages/zeromq/-/blob/main/PKGBUILD
+    # man pages aren't created when using cmake
+    # https://github.com/zeromq/libzmq/issues/4160
+    pushd ../doc
+    for FILE in *.txt; do
+        asciidoc \
+            -d manpage \
+            -b docbook \
+            -f asciidoc.conf \
+            -a zmq_version="${finalAttrs.version}" \
+            "''${FILE}"
+        xmlto --skip-validation man "''${FILE%.txt}.xml"
+    done
+    popd
+  '';
+
+  postInstall = ''
+    # Install manually created man pages
+    install -vDm644 -t "$out/share/man/man3" ../doc/*.3
+    install -vDm644 -t "$out/share/man/man7" ../doc/*.7
+  '';
+
+  passthru.tests = {
+    inherit
+      azmq
+      cppzmq
+      czmq
+      zmqpp
+      ;
+    pyzmq = python3.pkgs.pyzmq;
+    ffmpeg = ffmpeg.override { withZmq = true; };
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    branch = "4";
+    homepage = "http://www.zeromq.org";
+    description = "Intelligent Transport Layer";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ fpletz ];
+    pkgConfigModules = [ "libzmq" ];
+  };
+})
diff --git a/pkgs/development/libraries/zeromq/4.x.nix b/pkgs/development/libraries/zeromq/4.x.nix
deleted file mode 100644
index 6801eddc178f..000000000000
--- a/pkgs/development/libraries/zeromq/4.x.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libsodium,
-  asciidoc,
-  xmlto,
-  enableDrafts ? false,
-  # for passthru.tests
-  azmq,
-  cppzmq,
-  czmq,
-  zmqpp,
-  ffmpeg,
-  python3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zeromq";
-  version = "4.3.5";
-
-  src = fetchFromGitHub {
-    owner = "zeromq";
-    repo = "libzmq";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-q2h5y0Asad+fGB9haO4Vg7a1ffO2JSb7czzlhmT3VmI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    asciidoc
-    xmlto
-  ];
-
-  buildInputs = [ libsodium ];
-
-  doCheck = false; # fails all the tests (ctest)
-
-  cmakeFlags = [
-    (lib.cmakeBool "WITH_LIBSODIUM" true)
-    (lib.cmakeBool "ENABLE_CURVE" true)
-    (lib.cmakeBool "ENABLE_DRAFTS" enableDrafts)
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace '$'{prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
-      --replace '$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
-  '';
-
-  postBuild = ''
-    # From https://gitlab.archlinux.org/archlinux/packaging/packages/zeromq/-/blob/main/PKGBUILD
-    # man pages aren't created when using cmake
-    # https://github.com/zeromq/libzmq/issues/4160
-    pushd ../doc
-    for FILE in *.txt; do
-        asciidoc \
-            -d manpage \
-            -b docbook \
-            -f asciidoc.conf \
-            -a zmq_version="${finalAttrs.version}" \
-            "''${FILE}"
-        xmlto --skip-validation man "''${FILE%.txt}.xml"
-    done
-    popd
-  '';
-
-  postInstall = ''
-    # Install manually created man pages
-    install -vDm644 -t "$out/share/man/man3" ../doc/*.3
-    install -vDm644 -t "$out/share/man/man7" ../doc/*.7
-  '';
-
-  passthru.tests = {
-    inherit
-      azmq
-      cppzmq
-      czmq
-      zmqpp
-      ;
-    pyzmq = python3.pkgs.pyzmq;
-    ffmpeg = ffmpeg.override { withZmq = true; };
-  };
-
-  meta = {
-    branch = "4";
-    homepage = "http://www.zeromq.org";
-    description = "Intelligent Transport Layer";
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ fpletz ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0090e579371e..5a2946c06c3b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1432,6 +1432,7 @@ mapAliases {
 
   ### Z ###
 
+  zeromq4 = zeromq; # Added 2024-11-03
   zfsStable = zfs; # Added 2024-02-26
   zfsUnstable = zfs_unstable; # Added 2024-02-26
   zinc = zincsearch; # Added 2023-05-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a75f2b915919..94b92361fbac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11102,9 +11102,6 @@ with pkgs;
         stdenv;
   };
 
-  zeromq4 = callPackage ../development/libraries/zeromq/4.x.nix { };
-  zeromq = zeromq4;
-
   # requires a newer Apple SDK
   zig_0_9 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.9 {
     llvmPackages = llvmPackages_13;
