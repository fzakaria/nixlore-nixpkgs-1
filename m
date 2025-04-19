From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qlog: migrate to by-name
Date: Sat, 19 Apr 2025 13:30:45 +0000
Message-ID: <400076.patch.099fd91a385d@nixpkgs.nixlore.dev>
In-Reply-To: <400076@nixpkgs.nixlore.dev>
References: <400076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400076/commits/099fd91a385d8e39f2321222abdcedd1c27fb7ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qlog/default.nix | 63 ------------------------
 pkgs/by-name/ql/qlog/package.nix         | 57 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 57 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/radio/qlog/default.nix
 create mode 100644 pkgs/by-name/ql/qlog/package.nix

diff --git a/pkgs/applications/radio/qlog/default.nix b/pkgs/applications/radio/qlog/default.nix
deleted file mode 100644
index d14fdbed752c..000000000000
--- a/pkgs/applications/radio/qlog/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  fetchFromGitHub,
-  qtbase,
-  stdenv,
-  lib,
-  wrapQtAppsHook,
-  qmake,
-  qtcharts,
-  qtwebengine,
-  qtserialport,
-  qtwebchannel,
-  hamlib,
-  qtkeychain,
-  pkg-config,
-  cups,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qlog";
-  version = "0.43.1";
-
-  src = fetchFromGitHub {
-    owner = "foldynl";
-    repo = "QLog";
-    rev = "v${version}";
-    hash = "sha256-D3WtvSHDauo/9py9To2Kn+20vrSvgw+b1+H0inNnRJI=";
-    fetchSubmodules = true;
-  };
-
-  env.NIX_LDFLAGS = "-lhamlib";
-
-  buildInputs =
-    [
-      qtbase
-      qtcharts
-      qtwebengine
-      qtserialport
-      qtwebchannel
-      hamlib
-      qtkeychain
-    ]
-    ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-      cups
-    ]);
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    qmake
-    pkg-config
-  ];
-
-  meta = with lib; {
-    description = "Amateur radio logbook software";
-    mainProgram = "qlog";
-    license = with licenses; [ gpl3Only ];
-    homepage = "https://github.com/foldynl/QLog";
-    maintainers = with maintainers; [
-      oliver-koss
-      mkg20001
-    ];
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/by-name/ql/qlog/package.nix b/pkgs/by-name/ql/qlog/package.nix
new file mode 100644
index 000000000000..8d64864c4841
--- /dev/null
+++ b/pkgs/by-name/ql/qlog/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  cups,
+  hamlib,
+  pkg-config,
+  qt6,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qlog";
+  version = "0.43.1";
+
+  src = fetchFromGitHub {
+    owner = "foldynl";
+    repo = "QLog";
+    tag = "v${version}";
+    hash = "sha256-D3WtvSHDauo/9py9To2Kn+20vrSvgw+b1+H0inNnRJI=";
+    fetchSubmodules = true;
+  };
+
+  env.NIX_LDFLAGS = "-lhamlib";
+
+  buildInputs =
+    [
+      hamlib
+      qt6.qtbase
+      qt6.qtcharts
+      qt6.qtserialport
+      qt6.qtwebchannel
+      qt6.qtwebengine
+      qt6Packages.qtkeychain
+    ]
+    ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+      cups
+    ]);
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "Amateur radio logbook software";
+    mainProgram = "qlog";
+    license = with lib.licenses; [ gpl3Only ];
+    homepage = "https://github.com/foldynl/QLog";
+    maintainers = with lib.maintainers; [
+      oliver-koss
+      mkg20001
+    ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f437d305aa12..bc7f16478daa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4975,8 +4975,6 @@ with pkgs;
 
   qlcplus = libsForQt5.callPackage ../applications/misc/qlcplus { };
 
-  qlog = qt6Packages.callPackage ../applications/radio/qlog { };
-
   quickbms = pkgsi686Linux.callPackage ../tools/archivers/quickbms { };
 
   qdigidoc = libsForQt5.callPackage ../tools/security/qdigidoc { };
