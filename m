From: "fly" <merspieler@alwaysdata.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seadrive-gui: Init at 2.0.16
Date: Sat, 13 Apr 2024 17:55:18 +0000
Message-ID: <303872.patch.8137426e80d3@nixpkgs.nixlore.dev>
In-Reply-To: <303872@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872/commits/8137426e80d316337638addcbe0bb0174da06da4
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: fly <merspieler@alwaysdata.com>
---
 .../seadrive-gui/fix_webkit_webengine.patch   | 12 +++++
 pkgs/by-name/se/seadrive-gui/package.nix      | 53 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch
 create mode 100644 pkgs/by-name/se/seadrive-gui/package.nix

diff --git a/pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch b/pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch
new file mode 100644
index 000000000000..6b4a773b3e2b
--- /dev/null
+++ b/pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch
@@ -0,0 +1,12 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c952008..f4afb47 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -181,6 +181,7 @@ ENDIF()
+ 
+ SET(USE_QT_LIBRARIES
+     Core Gui Widgets LinguistTools Network Test
++    ${WEBKIT_NAME} ${WEBKIT_WIDGETS_NAME}
+     )
+ 
+ IF (${CMAKE_SYSTEM_NAME} MATCHES "Linux")
diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
new file mode 100644
index 000000000000..c6503c5bec60
--- /dev/null
+++ b/pkgs/by-name/se/seadrive-gui/package.nix
@@ -0,0 +1,53 @@
+{ cmake
+, fetchFromGitHub
+, pkg-config
+, stdenv
+, lib
+, extra-cmake-modules
+# Package dependencies
+, libsepol
+, seadrive-fuse
+, qt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "seadrive-gui";
+  version = "2.0.16";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seadrive-gui";
+    rev = "v${version}";
+    sha256 = "0gi2l2knyl0903fslwdhkqlm3p88dznk5nns9lfimbk8as8qd0mf";
+  };
+
+  patches = [ ./fix_webkit_webengine.patch ];
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    cmake
+    pkg-config
+    qt5.qttools
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    libsepol
+    seadrive-fuse
+    qt5.qtwebengine
+  ] ++ seadrive-fuse.buildInputs;
+
+  # seadrive-gui calls seadrive-fuse/bin/seadrive at runtime
+  # seadrive-fuse implements the actual file syncing,
+  # while seadrive-gui is a gui to call and monitor seadrive-fuse
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ seadrive-fuse ]}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/haiwen/seadrive-gui";
+    description = "GUI part of Seafile drive";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nayala ];
+  };
+}
