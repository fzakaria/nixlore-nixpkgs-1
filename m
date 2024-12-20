From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/6]_lib2geom:_1.3_=E2=86=92_1.4?=
Date: Fri, 20 Dec 2024 13:07:09 +0000
Message-ID: <366809.patch.338f74750819@nixpkgs.nixlore.dev>
In-Reply-To: <366809@nixpkgs.nixlore.dev>
References: <366809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366809/commits/338f747508197e94a101cce71c13b51cda8747bf
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/inkscape/lib2geom/-/compare/1.3...1.4

Also migrate to pkgs/by-name. The `stdenv` override is no longer necessary.

(cherry picked from commit b31ee5c7e268c71b559df70f5ea3455c0c4deaef)
---
 pkgs/by-name/li/lib2geom/package.nix          |  98 +++++++++++++++
 .../libraries/lib2geom/default.nix            | 112 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 98 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/li/lib2geom/package.nix
 delete mode 100644 pkgs/development/libraries/lib2geom/default.nix

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
new file mode 100644
index 000000000000..13e9219537fa
--- /dev/null
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -0,0 +1,98 @@
+{
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  ninja,
+  pkg-config,
+  boost,
+  glib,
+  gsl,
+  cairo,
+  double-conversion,
+  gtest,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lib2geom";
+  version = "1.4";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    owner = "inkscape";
+    repo = "lib2geom";
+    rev = "refs/tags/${version}";
+    hash = "sha256-kbcnefzNhUj/ZKZaB9r19bpI68vxUKOLVAwUXSr/zz0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    glib
+    gsl
+    cairo
+    double-conversion
+  ];
+
+  nativeCheckInputs = [
+    gtest
+  ];
+
+  cmakeFlags = [
+    "-D2GEOM_BUILD_SHARED=ON"
+  ];
+
+  doCheck = true;
+
+  # TODO: Update cmake hook to make it simpler to selectively disable cmake tests: #113829
+  checkPhase =
+    let
+      disabledTests =
+        lib.optionals stdenv.hostPlatform.isAarch64 [
+          # Broken on all platforms, test just accidentally passes on some.
+          # https://gitlab.com/inkscape/lib2geom/-/issues/63
+          "elliptical-arc-test"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isMusl [
+          # Fails due to rounding differences
+          # https://gitlab.com/inkscape/lib2geom/-/issues/70
+          "circle-test"
+        ]
+        ++ lib.optionals (stdenv.hostPlatform.system != "x86_64-linux") [
+          # https://gitlab.com/inkscape/lib2geom/-/issues/69
+          "polynomial-test"
+
+          # https://gitlab.com/inkscape/lib2geom/-/issues/75
+          "line-test"
+
+          # Failure observed on aarch64-darwin
+          "bezier-test"
+          "ellipse-test"
+        ];
+    in
+    ''
+      runHook preCheck
+      ctest --output-on-failure -E '^${lib.concatStringsSep "|" disabledTests}$'
+      runHook postCheck
+    '';
+
+  meta = with lib; {
+    description = "Easy to use 2D geometry library in C++";
+    homepage = "https://gitlab.com/inkscape/lib2geom";
+    license = [
+      licenses.lgpl21Only
+      licenses.mpl11
+    ];
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
deleted file mode 100644
index 9548ee49408a..000000000000
--- a/pkgs/development/libraries/lib2geom/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  stdenv,
-  fetchpatch,
-  fetchFromGitLab,
-  cmake,
-  ninja,
-  pkg-config,
-  boost,
-  glib,
-  gsl,
-  cairo,
-  double-conversion,
-  gtest,
-  lib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lib2geom";
-  version = "1.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    owner = "inkscape";
-    repo = "lib2geom";
-    rev = "refs/tags/${version}";
-    hash = "sha256-llUpW8VRBD8RKaGfyedzsMbLRb8DIo0ePt6m2T2w7Po=";
-  };
-
-  patches = [
-    # Fix compilation with Clang.
-    # https://gitlab.com/inkscape/lib2geom/-/merge_requests/102
-    (fetchpatch {
-      url = "https://gitlab.com/inkscape/lib2geom/-/commit/a5b5ac7d992023f8a80535ede60421e73ecd8e20.patch";
-      hash = "sha256-WJYkk3WRYVyPSvyTbKDUrYvUwFgKA9mmTiEWtYQqM4Q=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.com/inkscape/lib2geom/-/commit/23d9393af4bee17aeb66a3c13bdad5dbed982d08.patch";
-      hash = "sha256-LAaGMIXpDI/Wzv5E2LasW1Y2/G4ukhuEzDmFu3AzZOA=";
-    })
-
-    # Fix ellipses rendering near page corners.
-    # https://gitlab.com/inkscape/lib2geom/-/issues/66
-    (fetchpatch {
-      url = "https://gitlab.com/inkscape/lib2geom/-/commit/039ce8d4af23a0a2a9d48eb970b321d9795dcc08.patch";
-      hash = "sha256-JfgGrqBcYSYKcdl4Bt7vGZ4aTBPSHM6JjZ95IlzxPwI=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.com/inkscape/lib2geom/-/commit/cf523857e48c87f9f6a09217bdf935fff457823d.patch";
-      hash = "sha256-BRg8ANHMSgoi6vt9PNbhwG1fRkzEPXb4gPTPO3sY0XE=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost
-    glib
-    gsl
-    cairo
-    double-conversion
-  ];
-
-  nativeCheckInputs = [
-    gtest
-  ];
-
-  cmakeFlags = [
-    "-D2GEOM_BUILD_SHARED=ON"
-  ];
-
-  doCheck = true;
-
-  # TODO: Update cmake hook to make it simpler to selectively disable cmake tests: #113829
-  checkPhase =
-    let
-      disabledTests =
-        lib.optionals stdenv.hostPlatform.isAarch64 [
-          # Broken on all platforms, test just accidentally passes on some.
-          # https://gitlab.com/inkscape/lib2geom/-/issues/63
-          "elliptical-arc-test"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isMusl [
-          # Fails due to rounding differences
-          # https://gitlab.com/inkscape/lib2geom/-/issues/70
-          "circle-test"
-        ];
-    in
-    ''
-      runHook preCheck
-      ctest --output-on-failure -E '^${lib.concatStringsSep "|" disabledTests}$'
-      runHook postCheck
-    '';
-
-  meta = with lib; {
-    description = "Easy to use 2D geometry library in C++";
-    homepage = "https://gitlab.com/inkscape/lib2geom";
-    license = [
-      licenses.lgpl21Only
-      licenses.mpl11
-    ];
-    maintainers = with maintainers; [ jtojnar ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d5c82644e3d..9ed6ce280a38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9766,10 +9766,6 @@ with pkgs;
 
   lcms = lcms2;
 
-  lib2geom = callPackage ../development/libraries/lib2geom {
-    stdenv = if stdenv.cc.isClang then llvmPackages_13.stdenv else stdenv;
-  };
-
   libacr38u = callPackage ../tools/security/libacr38u {
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
