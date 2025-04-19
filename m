From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] box2d: move to pkgs/by-name
Date: Sat, 19 Apr 2025 17:02:15 +0000
Message-ID: <400125.patch.29ae96054463@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/29ae96054463945a269eba62772750e8c1c88f80
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/box2d/package.nix            | 70 +++++++++++++++++
 pkgs/development/libraries/box2d/default.nix | 81 --------------------
 pkgs/top-level/all-packages.nix              |  9 ---
 3 files changed, 70 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/bo/box2d/package.nix
 delete mode 100644 pkgs/development/libraries/box2d/default.nix

diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
new file mode 100644
index 000000000000..deb842eb92ce
--- /dev/null
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libGLU,
+  libGL,
+  libglut,
+  libX11,
+  libXcursor,
+  libXinerama,
+  libXrandr,
+  xorgproto,
+  libXi,
+  pkg-config,
+  settingsFile ? "include/box2d/b2_settings.h",
+}:
+
+let
+  inherit (lib) cmakeBool optionals;
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "box2d";
+  version = "2.4.2";
+
+  src = fetchFromGitHub {
+    owner = "erincatto";
+    repo = "box2d";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yvhpgiZpjTPeSY7Ma1bh4LwIokUUKB10v2WHlamL9D8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libGL
+    libGLU
+    libX11
+    libXcursor
+    libXi
+    libXinerama
+    libXrandr
+    libglut
+    xorgproto
+  ];
+
+  cmakeFlags = [
+    (cmakeBool "BOX2D_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  prePatch = ''
+    substituteInPlace ${settingsFile}  \
+      --replace-fail 'b2_maxPolygonVertices	8' 'b2_maxPolygonVertices	15'
+  '';
+
+  # tests are broken on 2.4.2 and 2.3.x doesn't have tests: https://github.com/erincatto/box2d/issues/677
+  doCheck = lib.versionAtLeast finalAttrs.version "2.4.2";
+
+  meta = with lib; {
+    description = "2D physics engine";
+    homepage = "https://box2d.org/";
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.unix;
+    license = licenses.zlib;
+  };
+})
diff --git a/pkgs/development/libraries/box2d/default.nix b/pkgs/development/libraries/box2d/default.nix
deleted file mode 100644
index 197d9313de27..000000000000
--- a/pkgs/development/libraries/box2d/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libGLU,
-  libGL,
-  libglut,
-  libX11,
-  libXcursor,
-  libXinerama,
-  libXrandr,
-  xorgproto,
-  libXi,
-  pkg-config,
-  Carbon,
-  Cocoa,
-  Kernel,
-  OpenGL,
-  settingsFile ? "include/box2d/b2_settings.h",
-}:
-
-let
-  inherit (lib) cmakeBool optionals;
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "box2d";
-  version = "2.4.2";
-
-  src = fetchFromGitHub {
-    owner = "erincatto";
-    repo = "box2d";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-yvhpgiZpjTPeSY7Ma1bh4LwIokUUKB10v2WHlamL9D8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      libGLU
-      libGL
-      libglut
-      libX11
-      libXcursor
-      libXinerama
-      libXrandr
-      xorgproto
-      libXi
-    ]
-    ++ optionals stdenv.hostPlatform.isDarwin [
-      Carbon
-      Cocoa
-      Kernel
-      OpenGL
-    ];
-
-  cmakeFlags = [
-    (cmakeBool "BOX2D_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
-  ];
-
-  prePatch = ''
-    substituteInPlace ${settingsFile}  \
-      --replace-fail 'b2_maxPolygonVertices	8' 'b2_maxPolygonVertices	15'
-  '';
-
-  # tests are broken on 2.4.2 and 2.3.x doesn't have tests: https://github.com/erincatto/box2d/issues/677
-  doCheck = lib.versionAtLeast finalAttrs.version "2.4.2";
-
-  meta = with lib; {
-    description = "2D physics engine";
-    homepage = "https://box2d.org/";
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.unix;
-    license = licenses.zlib;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 246b7121d3bc..d59e0d200652 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9010,15 +9010,6 @@ with pkgs;
     botan3
     ;
 
-  box2d = callPackage ../development/libraries/box2d {
-    inherit (darwin.apple_sdk.frameworks)
-      Carbon
-      Cocoa
-      Kernel
-      OpenGL
-      ;
-  };
-
   c-ares = callPackage ../development/libraries/c-ares { };
 
   c-aresMinimal = callPackage ../development/libraries/c-ares {
