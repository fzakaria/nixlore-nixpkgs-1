From: "Daniel Albert" <git@esclear.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgmodeler: move to by-name
Date: Sat, 10 May 2025 00:54:07 +0000
Message-ID: <405741.patch.4ed0dee987dc@nixpkgs.nixlore.dev>
In-Reply-To: <405741@nixpkgs.nixlore.dev>
References: <405741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405741/commits/4ed0dee987dc3039f8d0c2fc8a9ef53ba1e58ad4
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pgmodeler/default.nix | 92 --------------------
 pkgs/by-name/pg/pgmodeler/package.nix        | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 91 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/misc/pgmodeler/default.nix
 create mode 100644 pkgs/by-name/pg/pgmodeler/package.nix

diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
deleted file mode 100644
index 884acd7aaa77..000000000000
--- a/pkgs/applications/misc/pgmodeler/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  copyDesktopItems,
-  fetchFromGitHub,
-  makeDesktopItem,
-  wrapQtAppsHook,
-  pkg-config,
-  qmake,
-  qtwayland,
-  qtsvg,
-  libpq,
-  cups,
-  libxml2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pgmodeler";
-  version = "1.1.6";
-
-  src = fetchFromGitHub {
-    owner = "pgmodeler";
-    repo = "pgmodeler";
-    rev = "v${version}";
-    sha256 = "sha256-ZoWCXCRaFQMf/RbcgXZQiF4+TDogdMOtccxOTk1c7Jw=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    wrapQtAppsHook
-    copyDesktopItems
-  ];
-  qmakeFlags =
-    [
-      "pgmodeler.pro"
-      "CONFIG+=release"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "PGSQL_INC=${lib.getDev libpq}/include"
-      "PGSQL_LIB=${lib.getLib libpq}/lib/libpq.dylib"
-      "XML_INC=${libxml2.dev}/include/libxml2"
-      "XML_LIB=${libxml2.out}/lib/libxml2.dylib"
-      "PREFIX=${placeholder "out"}/Applications/pgModeler.app/Contents"
-    ];
-
-  buildInputs =
-    [
-      libpq
-      qtsvg
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      cups
-      libxml2
-    ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "pgModeler";
-      exec = "pgmodeler";
-      icon = "pgmodeler";
-      desktopName = "PgModeler";
-      genericName = "PgModeler";
-      comment = meta.description;
-      categories = [ "Development" ];
-      startupWMClass = "pgmodeler";
-    })
-  ];
-
-  postInstall =
-    ''
-      install -Dm444 apps/pgmodeler/res/windows_ico.ico $out/share/icons/hicolor/256x256/apps/pgmodeler.ico
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/bin
-      for item in pgmodeler pgmodeler-{cli,se,ch}
-      do
-        ln -s $out/Applications/pgModeler.app/Contents/MacOS/$item $out/bin
-      done
-    '';
-
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
-
-  meta = with lib; {
-    description = "Database modeling tool for PostgreSQL";
-    homepage = "https://pgmodeler.io/";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.esclear ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/pg/pgmodeler/package.nix b/pkgs/by-name/pg/pgmodeler/package.nix
new file mode 100644
index 000000000000..4bd18f89c949
--- /dev/null
+++ b/pkgs/by-name/pg/pgmodeler/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  copyDesktopItems,
+  fetchFromGitHub,
+  makeDesktopItem,
+  pkg-config,
+  libpq,
+  cups,
+  libxml2,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pgmodeler";
+  version = "1.1.6";
+
+  src = fetchFromGitHub {
+    owner = "pgmodeler";
+    repo = "pgmodeler";
+    rev = "v${version}";
+    sha256 = "sha256-ZoWCXCRaFQMf/RbcgXZQiF4+TDogdMOtccxOTk1c7Jw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6.qmake
+    qt6.wrapQtAppsHook
+    copyDesktopItems
+  ];
+
+  qmakeFlags =
+    [
+      "pgmodeler.pro"
+      "CONFIG+=release"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "PGSQL_INC=${lib.getDev libpq}/include"
+      "PGSQL_LIB=${lib.getLib libpq}/lib/libpq.dylib"
+      "XML_INC=${libxml2.dev}/include/libxml2"
+      "XML_LIB=${libxml2.out}/lib/libxml2.dylib"
+      "PREFIX=${placeholder "out"}/Applications/pgModeler.app/Contents"
+    ];
+
+  buildInputs =
+    [
+      qt6.qtbase
+      qt6.qtsvg
+      libpq
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cups
+      libxml2
+    ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "pgModeler";
+      exec = "pgmodeler";
+      icon = "pgmodeler";
+      desktopName = "PgModeler";
+      genericName = "PgModeler";
+      comment = meta.description;
+      categories = [ "Development" ];
+      startupWMClass = "pgmodeler";
+    })
+  ];
+
+  postInstall =
+    ''
+      install -Dm444 apps/pgmodeler/res/windows_ico.ico $out/share/icons/hicolor/256x256/apps/pgmodeler.ico
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/bin
+      for item in pgmodeler pgmodeler-{cli,se,ch}
+      do
+        ln -s $out/Applications/pgModeler.app/Contents/MacOS/$item $out/bin
+      done
+    '';
+
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  meta = with lib; {
+    description = "Database modeling tool for PostgreSQL";
+    homepage = "https://pgmodeler.io/";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.esclear ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43ecd33124f6..3e26ae043e83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16631,8 +16631,6 @@ with pkgs;
 
   pgadmin4-desktopmode = callPackage ../tools/admin/pgadmin { server-mode = false; };
 
-  pgmodeler = qt6Packages.callPackage ../applications/misc/pgmodeler { };
-
   philipstv = with python3Packages; toPythonApplication philipstv;
 
   pyupgrade = with python3Packages; toPythonApplication pyupgrade;
