From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hobbits: migrate to by-name
Date: Wed, 16 Apr 2025 19:48:35 +0000
Message-ID: <399305.patch.6bc52f475d8a@nixpkgs.nixlore.dev>
In-Reply-To: <399305@nixpkgs.nixlore.dev>
References: <399305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399305/commits/6bc52f475d8a0f6a607245a39bea8f18aaca55d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hobbits/package.nix     | 56 ++++++++++++++++++++++++
 pkgs/tools/graphics/hobbits/default.nix | 57 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 56 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/ho/hobbits/package.nix
 delete mode 100644 pkgs/tools/graphics/hobbits/default.nix

diff --git a/pkgs/by-name/ho/hobbits/package.nix b/pkgs/by-name/ho/hobbits/package.nix
new file mode 100644
index 000000000000..40afc2fbbadc
--- /dev/null
+++ b/pkgs/by-name/ho/hobbits/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  pffft,
+  libpcap,
+  libusb1,
+  python3,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hobbits";
+  version = "0.55.0";
+
+  src = fetchFromGitHub {
+    owner = "Mahlet-Inc";
+    repo = "hobbits";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W6QBLj+GkmM88cOVSIc1PLiVXysjv74J7citFW6SRDM=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/hobbits-core/settingsdata.cpp \
+      --replace-warn "pythonHome = \"/usr\"" "pythonHome = \"${python3}\""
+    substituteInPlace cmake/gitversion.cmake \
+      --replace-warn "[Mystery Build]" "${finalAttrs.version}"
+  '';
+
+  buildInputs = [
+    pffft
+    libpcap
+    libusb1
+    python3
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "USE_SYSTEM_PFFFT" true) ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing";
+
+  meta = {
+    description = "Multi-platform GUI for bit-based analysis, processing, and visualization";
+    homepage = "https://github.com/Mahlet-Inc/hobbits";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/graphics/hobbits/default.nix b/pkgs/tools/graphics/hobbits/default.nix
deleted file mode 100644
index 46b72e5b92d5..000000000000
--- a/pkgs/tools/graphics/hobbits/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  pffft,
-  libpcap,
-  libusb1,
-  python3,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hobbits";
-  version = "0.55.0";
-
-  src = fetchFromGitHub {
-    owner = "Mahlet-Inc";
-    repo = "hobbits";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-W6QBLj+GkmM88cOVSIc1PLiVXysjv74J7citFW6SRDM=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/hobbits-core/settingsdata.cpp \
-      --replace-warn "pythonHome = \"/usr\"" "pythonHome = \"${python3}\""
-    substituteInPlace cmake/gitversion.cmake \
-      --replace-warn "[Mystery Build]" "${finalAttrs.version}"
-  '';
-
-  buildInputs = [
-    pffft
-    libpcap
-    libusb1
-    python3
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  cmakeFlags = [ (lib.cmakeBool "USE_SYSTEM_PFFFT" true) ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing";
-
-  meta = {
-    description = "Multi-platform GUI for bit-based analysis, processing, and visualization";
-    homepage = "https://github.com/Mahlet-Inc/hobbits";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sikmir ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74de04a60503..edb35316c35e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3810,8 +3810,6 @@ with pkgs;
     buildGoModule = buildGo123Module;
   };
 
-  hobbits = libsForQt5.callPackage ../tools/graphics/hobbits { };
-
   highlight = callPackage ../tools/text/highlight {
     lua = lua5;
   };
