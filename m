From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.libusermetrics: Fetch submitted changes from upstream
Date: Sat, 21 Oct 2023 22:28:45 +0000
Message-ID: <262622.patch.70ac85e5ae06@nixpkgs.nixlore.dev>
In-Reply-To: <262622@nixpkgs.nixlore.dev>
References: <262622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262622/commits/70ac85e5ae06546cf063bc84931b715d02f165ec
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libusermetrics/default.nix    | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/lomiri/development/libusermetrics/default.nix b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
index 992d50f1aca7..65b7923a81cb 100644
--- a/pkgs/desktops/lomiri/development/libusermetrics/default.nix
+++ b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitLab
+, fetchpatch
 , gitUpdater
 , testers
 , cmake
@@ -39,22 +40,31 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  postPatch = ''
-    substituteInPlace data/CMakeLists.txt \
-      --replace '/etc' "$out/etc"
+  patches = [
+    # Only require libqtdbustest when building tests
+    # Remove when version > 1.3.1
+    (fetchpatch {
+      name = "0001-libusermetrics-Only-require-libqtdbustest-when-building-tests.patch";
+      url = "https://gitlab.com/ubports/development/core/libusermetrics/-/commit/45931f2bac3de24857a296edd6530c2f3c0adeac.patch";
+      hash = "sha256-dRsN7nEq3P9gc6TzmPEkugZ2ZgKdXb6a2hE5QUiCWZI=";
+    })
+
+    # Use GNUInstallDirs variables for more install destinations
+    # Remove when version > 1.3.1
+    (fetchpatch {
+      name = "0002-libusermetrics-Use-GNUInstallDirs-variables-for-more-install-destinations.patch";
+      url = "https://gitlab.com/ubports/development/core/libusermetrics/-/commit/d44bc8d715fcf9bccbe92cae1b54f32220623b88.patch";
+      hash = "sha256-PiJBbRbv/yEUlPhL9mBlu+qvSNjlVPXPqpn18I+Suuc=";
+    })
+  ];
 
+  postPatch = ''
     # Tries to query QMake for QT_INSTALL_QML variable, would return broken paths into /build/qtbase-<commit> even if qmake was available
     substituteInPlace src/modules/UserMetrics/CMakeLists.txt \
       --replace "\''${QT_IMPORTS_DIR}/UserMetrics" '${placeholder "out"}/${qtbase.qtQmlPrefix}/UserMetrics'
 
-    substituteInPlace src/libusermetricsinput/CMakeLists.txt \
-      --replace 'RUNTIME DESTINATION bin' 'RUNTIME DESTINATION ''${CMAKE_INSTALL_BINDIR}'
-
     substituteInPlace doc/CMakeLists.txt \
       --replace "\''${CMAKE_INSTALL_DATAROOTDIR}/doc/libusermetrics-doc" "\''${CMAKE_INSTALL_DOCDIR}"
-  '' + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
-    # Only needed by tests
-    sed -i -e '/QTDBUSTEST/d' CMakeLists.txt
   '';
 
   strictDeps = true;
