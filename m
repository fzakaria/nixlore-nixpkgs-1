From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] albert: move to by-name
Date: Sun, 08 Sep 2024 17:15:08 +0000
Message-ID: <340556.patch.6c09f62df7f3@nixpkgs.nixlore.dev>
In-Reply-To: <340556@nixpkgs.nixlore.dev>
References: <340556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340556/commits/6c09f62df7f32dc00c5954649d092052a51c31b5
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/albert/default.nix | 94 -----------------------
 pkgs/by-name/al/albert/package.nix        | 87 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 87 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/applications/misc/albert/default.nix
 create mode 100644 pkgs/by-name/al/albert/package.nix

diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
deleted file mode 100644
index 1e8f6c06e7c0..000000000000
--- a/pkgs/applications/misc/albert/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libqalculate,
-  muparser,
-  libarchive,
-  python3Packages,
-  qtbase,
-  qtscxml,
-  qtsvg,
-  qtdeclarative,
-  qtwayland,
-  qt5compat,
-  qttools,
-  wrapQtAppsHook,
-  nix-update-script,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "albert";
-  version = "0.26.3";
-
-  src = fetchFromGitHub {
-    owner = "albertlauncher";
-    repo = "albert";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-f5dTGthT8rGPjW41BaPtQlf8C10TUBmIzkhsCTgNeg4=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      libqalculate
-      libarchive
-      muparser
-      qtbase
-      qtscxml
-      qtsvg
-      qtdeclarative
-      qtwayland
-      qt5compat
-      qttools
-    ]
-    ++ (with python3Packages; [
-      python
-      pybind11
-    ]);
-
-  postPatch = ''
-    find -type f -name CMakeLists.txt -exec sed -i {} -e '/INSTALL_RPATH/d' \;
-
-    substituteInPlace src/app/qtpluginprovider.cpp \
-      --replace-fail "QStringList install_paths;" "QStringList install_paths;${"\n"}install_paths << QFileInfo(\"$out/lib\").canonicalFilePath();"
-  '';
-
-  postFixup = ''
-    for i in $out/{bin/.albert-wrapped,lib/albert/plugins/*.so}; do
-      patchelf $i --add-rpath $out/lib/albert
-    done
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Fast and flexible keyboard launcher";
-    longDescription = ''
-      Albert is a desktop agnostic launcher. Its goals are usability and beauty,
-      performance and extensibility. It is written in C++ and based on the Qt
-      framework.
-    '';
-    homepage = "https://albertlauncher.github.io";
-    changelog = "https://github.com/albertlauncher/albert/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    # See: https://github.com/NixOS/nixpkgs/issues/279226
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      ericsagnes
-      synthetica
-      eljamm
-    ];
-    mainProgram = "albert";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/al/albert/package.nix b/pkgs/by-name/al/albert/package.nix
new file mode 100644
index 000000000000..cde9f01547c0
--- /dev/null
+++ b/pkgs/by-name/al/albert/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  cmake,
+  libqalculate,
+  muparser,
+  libarchive,
+  python3Packages,
+  nix-update-script,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "albert";
+  version = "0.26.3";
+
+  src = fetchFromGitHub {
+    owner = "albertlauncher";
+    repo = "albert";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-f5dTGthT8rGPjW41BaPtQlf8C10TUBmIzkhsCTgNeg4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      libqalculate
+      libarchive
+      muparser
+      qt6.qtbase
+      qt6.qtscxml
+      qt6.qtsvg
+      qt6.qtdeclarative
+      qt6.qtwayland
+      qt6.qt5compat
+      qt6.qttools
+    ]
+    ++ (with python3Packages; [
+      python
+      pybind11
+    ]);
+
+  postPatch = ''
+    find -type f -name CMakeLists.txt -exec sed -i {} -e '/INSTALL_RPATH/d' \;
+
+    substituteInPlace src/app/qtpluginprovider.cpp \
+      --replace-fail "QStringList install_paths;" "QStringList install_paths;${"\n"}install_paths << QFileInfo(\"$out/lib\").canonicalFilePath();"
+  '';
+
+  postFixup = ''
+    for i in $out/{bin/.albert-wrapped,lib/albert/plugins/*.so}; do
+      patchelf $i --add-rpath $out/lib/albert
+    done
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Fast and flexible keyboard launcher";
+    longDescription = ''
+      Albert is a desktop agnostic launcher. Its goals are usability and beauty,
+      performance and extensibility. It is written in C++ and based on the Qt
+      framework.
+    '';
+    homepage = "https://albertlauncher.github.io";
+    changelog = "https://github.com/albertlauncher/albert/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    # See: https://github.com/NixOS/nixpkgs/issues/279226
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      ericsagnes
+      synthetica
+      eljamm
+    ];
+    mainProgram = "albert";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2cab3581603..c82d2aba8a22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1623,8 +1623,6 @@ with pkgs;
   inherit (recurseIntoAttrs (callPackage ../tools/package-management/akku { }))
     akku akkuPackages;
 
-  albert = qt6Packages.callPackage ../applications/misc/albert { };
-
   alice-lg = callPackage ../servers/alice-lg{ };
 
   alice-tools = callPackage ../tools/games/alice-tools {
