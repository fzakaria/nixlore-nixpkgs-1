From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] qtorganizer-mkcal: init at 0-unstable-2025-02-14
Date: Fri, 20 Dec 2024 22:52:04 +0000
Message-ID: <366949.patch.2a07a335f349@nixpkgs.nixlore.dev>
In-Reply-To: <366949@nixpkgs.nixlore.dev>
References: <366949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366949/commits/2a07a335f349d1ead6758e1f05b5d5cab1b13a1b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtorganizer-mkcal/package.nix | 91 +++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/qt/qtorganizer-mkcal/package.nix

diff --git a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
new file mode 100644
index 000000000000..2b7497545794
--- /dev/null
+++ b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
@@ -0,0 +1,91 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  cmake,
+  extra-cmake-modules,
+  libsForQt5,
+  mkcal,
+  pkg-config,
+  tzdata,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qtorganizer-mkcal";
+  version = "0-unstable-2025-02-14";
+
+  src = fetchFromGitHub {
+    owner = "dcaliste";
+    repo = "qtorganizer-mkcal";
+    rev = "3090565d70ecdfaad2cba57d5a895fa69afd024a";
+    hash = "sha256-ZNAcqjkVf9efP+WWTDr2YFZT+eZdIJAfX45Gm0+Y81A=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}/qt5/plugins' 'DESTINATION ''${CMAKE_INSTALL_PREFIX}/${libsForQt5.qtbase.qtPluginPrefix}'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      extra-cmake-modules
+      mkcal
+    ]
+    ++ (with libsForQt5; [
+      kcalendarcore
+      qtbase
+      qtpim
+    ]);
+
+  nativeCheckInputs = [
+    tzdata
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "INSTALL_TESTS" false)
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  preCheck =
+    let
+      listToQtVar = suffix: lib.makeSearchPathOutput "bin" suffix;
+    in
+    ''
+      export QT_QPA_PLATFORM=minimal
+      export QT_PLUGIN_PATH=${
+        listToQtVar libsForQt5.qtbase.qtPluginPrefix (
+          with libsForQt5;
+          [
+            qtbase
+            qtpim
+          ]
+        )
+      }
+
+      # Wants to load the just-built plugin, doesn't try to set up the build dir / environment for that
+      mkdir -p $TMP/fake-install/organizer
+      cp ./src/libqtorganizer_mkcal.so $TMP/fake-install/organizer
+      export QT_PLUGIN_PATH=$TMP/fake-install:$QT_PLUGIN_PATH
+    '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "QtOrganizer plugin using sqlite via mKCal";
+    homepage = "https://github.com/dcaliste/qtorganizer-mkcal";
+    license = lib.licenses.bsd3;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+  };
+})
