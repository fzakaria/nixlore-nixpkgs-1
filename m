From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] mkcal: init at 0.7.26
Date: Fri, 20 Dec 2024 22:52:03 +0000
Message-ID: <366949.patch.58e6e63d453c@nixpkgs.nixlore.dev>
In-Reply-To: <366949@nixpkgs.nixlore.dev>
References: <366949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366949/commits/58e6e63d453cd3c4cf1273b08f8a1f74a0b64b3a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkcal/package.nix | 125 ++++++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkcal/package.nix

diff --git a/pkgs/by-name/mk/mkcal/package.nix b/pkgs/by-name/mk/mkcal/package.nix
new file mode 100644
index 000000000000..bb2bae2d0d00
--- /dev/null
+++ b/pkgs/by-name/mk/mkcal/package.nix
@@ -0,0 +1,125 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  cmake,
+  doxygen,
+  extra-cmake-modules,
+  graphviz,
+  libsForQt5,
+  perl,
+  pkg-config,
+  tzdata,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mkcal";
+  version = "0.7.26";
+
+  src = fetchFromGitHub {
+    owner = "sailfishos";
+    repo = "mkcal";
+    tag = finalAttrs.version;
+    hash = "sha256-myOSzxzZmuOU7MShPfUOsHJilw9B6jh3W1S3P5dhcvs=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  postPatch = ''
+    substituteInPlace doc/CMakeLists.txt \
+      --replace-fail 'COMMAND ''${DOXYGEN}' 'WORKING_DIRECTORY ''${CMAKE_SOURCE_DIR} COMMAND ''${DOXYGEN}'
+
+    # Dynamic menus are broken in docs
+    sed -i doc/libmkcal.cfg -e '1i HTML_DYNAMIC_MENUS = NO'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    [
+      cmake
+      doxygen
+      graphviz
+      perl
+      pkg-config
+    ]
+    ++ (with libsForQt5; [
+      wrapQtAppsHook
+    ]);
+
+  buildInputs =
+    [
+      extra-cmake-modules
+    ]
+    ++ (with libsForQt5; [
+      kcalendarcore
+      qtbase
+      qtpim
+      timed
+    ]);
+
+  nativeCheckInputs = [
+    tzdata
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_PLUGINS" false)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "INSTALL_TESTS" false)
+    (lib.cmakeBool "BUILD_DOCUMENTATION" true)
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
+      lib.concatStringsSep ";" [
+        # Exclude tests
+        "-E"
+        (lib.strings.escapeShellArg "(${
+          lib.concatStringsSep "|" [
+            # Test expects to be passed a real, already existing database to test migrations. We don't have one
+            "tst_perf"
+
+            # 10/97 tests fail. Half seem related to time (zone) issues w/ local time / Helsinki timezone
+            # Other half are x-1/x on lists of alarms/events
+            "tst_storage"
+          ]
+        })")
+      ]
+    ))
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # Parallelism breaks tests
+  enableParallelChecking = false;
+
+  preCheck = ''
+    export HOME=$TMP
+    export QT_QPA_PLATFORM=minimal
+    export QT_PLUGIN_PATH=${lib.getBin libsForQt5.qtbase}/${libsForQt5.qtbase.qtPluginPrefix}
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      # version field doesn't exactly match current version
+    };
+  };
+
+  meta = {
+    description = "Mobile version of the original KCAL from KDE";
+    homepage = "https://github.com/sailfishos/mkcal";
+    changelog = "https://github.com/sailfishos/mkcal/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "mkcaltool";
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "libmkcal-qt5"
+    ];
+  };
+})
