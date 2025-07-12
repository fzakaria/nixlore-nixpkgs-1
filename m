From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libremines: migrate to by-name
Date: Sat, 12 Jul 2025 13:21:44 +0000
Message-ID: <424588.patch.0df001137b8c@nixpkgs.nixlore.dev>
In-Reply-To: <424588@nixpkgs.nixlore.dev>
References: <424588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424588/commits/0df001137b8cf4556b077133412fe8ddbb8d4ec4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libremines/package.nix | 47 +++++++++++++++++++++++++
 pkgs/games/libremines/default.nix      | 48 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 47 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/li/libremines/package.nix
 delete mode 100644 pkgs/games/libremines/default.nix

diff --git a/pkgs/by-name/li/libremines/package.nix b/pkgs/by-name/li/libremines/package.nix
new file mode 100644
index 000000000000..2023e5ca9e01
--- /dev/null
+++ b/pkgs/by-name/li/libremines/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libremines";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Bollos00";
+    repo = "libremines";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TQwjEgtqAvKnrpia6VloRgFwtq5TNDmxU+ZWjtEK/n8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      qt6Packages.qtmultimedia
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qt6Packages.qtwayland
+    ];
+
+  cmakeFlags = [ "-DUSE_QT6=TRUE" ];
+
+  meta = {
+    description = "Qt based Minesweeper game";
+    mainProgram = "libremines";
+    longDescription = ''
+      A Free/Libre and Open Source Software Qt based Minesweeper game available for GNU/Linux, FreeBSD and Windows systems.
+    '';
+    homepage = "https://bollos00.github.io/LibreMines";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/libremines/default.nix b/pkgs/games/libremines/default.nix
deleted file mode 100644
index b3b7cda9d4c6..000000000000
--- a/pkgs/games/libremines/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  qtmultimedia,
-  qtwayland,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libremines";
-  version = "2.0.1";
-
-  src = fetchFromGitHub {
-    owner = "Bollos00";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-TQwjEgtqAvKnrpia6VloRgFwtq5TNDmxU+ZWjtEK/n8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      qtmultimedia
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      qtwayland
-    ];
-
-  cmakeFlags = [ "-DUSE_QT6=TRUE" ];
-
-  meta = with lib; {
-    description = "Qt based Minesweeper game";
-    mainProgram = "libremines";
-    longDescription = ''
-      A Free/Libre and Open Source Software Qt based Minesweeper game available for GNU/Linux, FreeBSD and Windows systems.
-    '';
-    homepage = "https://bollos00.github.io/LibreMines";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1703ecb84fc..d3cd91e996d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8658,8 +8658,6 @@ with pkgs;
     inherit (lomiri) cmake-extras;
   };
 
-  libremines = qt6.callPackage ../games/libremines { };
-
   librepo = callPackage ../tools/package-management/librepo { };
 
   libretranslate = with python3.pkgs; toPythonApplication libretranslate;
