From: "raspher" <raspher@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 2048-qt: init at 0.1.7
Date: Fri, 26 Jan 2024 18:31:41 +0000
Message-ID: <284073.patch.e4833312b3c3@nixpkgs.nixlore.dev>
In-Reply-To: <284073@nixpkgs.nixlore.dev>
References: <284073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284073/commits/e4833312b3c3d002f14aa497f90c7b2433e1f20e
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2048-qt/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/_2/_2048-qt/package.nix

diff --git a/pkgs/by-name/_2/_2048-qt/package.nix b/pkgs/by-name/_2/_2048-qt/package.nix
new file mode 100644
index 000000000000..c78ea9dded11
--- /dev/null
+++ b/pkgs/by-name/_2/_2048-qt/package.nix
@@ -0,0 +1,52 @@
+{ cmake
+, fetchFromGitHub
+, hicolor-icon-theme
+, lib
+, libsForQt5
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "2048-qt";
+  version = "0.1.7";
+  src = fetchFromGitHub {
+    owner = "OpenOrphanage";
+    repo = "2048-Qt";
+    rev = "v${version}";
+    hash = "sha256-Un1A5kSFKXtA3Z1YJwG2g6EgT3lB7mI5c44PpdmPRls=";
+  };
+
+  buildInputs = with libsForQt5.qt5; [
+    hicolor-icon-theme
+    qtquickcontrols2
+    qttools
+    qtbase
+  ];
+
+  nativeBuildInputs = with libsForQt5.qt5; [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  preConfigure = ''
+    sed -i 's|/opt/$${TARGET}/bin|'"`echo $out`"'/bin|' deployment.pri
+  '';
+
+  postInstall = ''
+    install -D -m644 res/icons/16x16/apps/${pname}.png "$out/share/icons/hicolor/16x16/apps/${pname}.png"
+    install -D -m644 res/icons/32x32/apps/${pname}.png "$out/share/icons/hicolor/32x32/apps/${pname}.png"
+    install -D -m644 res/icons/48x48/apps/${pname}.png "$out/share/icons/hicolor/48x48/apps/${pname}.png"
+    install -D -m644 res/icons/256x256/apps/${pname}.png "$out/share/icons/hicolor/256x256/apps/${pname}.png"
+    install -D -m644 res/icons/scalable/apps/${pname}.svg "$out/share/icons/hicolor/scalable/apps/${pname}.svg"
+    install -D -m644 res/${pname}.desktop "$out/share/applications/${pname}.desktop"
+    install -D -m644 res/man/${pname}.6 "$out/share/man/man6/${pname}.6"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/OpenOrphanage/2048-Qt";
+    description = "The 2048 number game implemented in Qt";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ raspher ];
+  };
+}
