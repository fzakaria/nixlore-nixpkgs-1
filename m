From: "Chatnoir Miki" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlitestudio: init at 3.4.4
Date: Thu, 22 Aug 2024 09:02:46 +0000
Message-ID: <336505.patch.f92d7e0351d7@nixpkgs.nixlore.dev>
In-Reply-To: <336505@nixpkgs.nixlore.dev>
References: <336505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336505/commits/f92d7e0351d7d683b707e0ea4d68f0535a0bdce4
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlitestudio/package.nix | 75 ++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlitestudio/package.nix

diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
new file mode 100644
index 000000000000..6dfce36186f8
--- /dev/null
+++ b/pkgs/by-name/sq/sqlitestudio/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libsForQt5,
+  readline,
+  tcl,
+  python3,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+stdenv.mkDerivation rec {
+  pname = "sqlitestudio";
+  version = "3.4.4";
+
+  src = fetchFromGitHub {
+    owner = "pawelsalawa";
+    repo = "sqlitestudio";
+    rev = version;
+    hash = "sha256-5oBYv8WxyfVvvqr15XApvn6P/lBxR8b6E+2acRkvX0U=";
+  };
+
+  nativeBuildInputs =
+    [ copyDesktopItems ]
+    ++ (with libsForQt5.qt5; [
+      qmake
+      qttools
+      wrapQtAppsHook
+    ]);
+
+  buildInputs =
+    [
+      readline
+      tcl
+      python3
+    ]
+    ++ (with libsForQt5.qt5; [
+      qtbase
+      qtsvg
+      qtdeclarative
+      qtscript
+    ]);
+
+  qmakeFlags = [ "./SQLiteStudio3" ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "sqlitestudio";
+      desktopName = "SQLiteStudio";
+      exec = "sqlitestudio";
+      icon = "sqlitestudio";
+      comment = "Database manager for SQLite";
+      terminal = false;
+      startupNotify = false;
+      categories = [ "Development" ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm755 \
+      ./SQLiteStudio3/guiSQLiteStudio/img/sqlitestudio.svg \
+      $out/share/pixmaps/sqlitestudio.svg
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Free, open source, multi-platform SQLite database manager";
+    homepage = "https://sqlitestudio.pl/";
+    license = lib.licenses.gpl3;
+    mainProgram = "sqlitestudio";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ asterismono ];
+  };
+}
