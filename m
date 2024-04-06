From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xiasl: init at 1.1.67
Date: Sat, 06 Apr 2024 13:21:22 +0000
Message-ID: <302104.patch.1302c610eed4@nixpkgs.nixlore.dev>
In-Reply-To: <302104@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104/commits/1302c610eed4230d2611aab007a9885c1cc2b580
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xiasl/package.nix | 76 +++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/xi/xiasl/package.nix

diff --git a/pkgs/by-name/xi/xiasl/package.nix b/pkgs/by-name/xi/xiasl/package.nix
new file mode 100644
index 000000000000..a34f23356b5f
--- /dev/null
+++ b/pkgs/by-name/xi/xiasl/package.nix
@@ -0,0 +1,76 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeDesktopItem
+, copyDesktopItems
+, libsForQt5
+, imagemagick
+, acpica-tools
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xiasl";
+  version = "1.1.67";
+
+  src = fetchFromGitHub {
+    owner = "ic005k";
+    repo = "Xiasl";
+    rev = finalAttrs.version;
+    hash = "sha256-6RJeNLgeFchCjYLcwKgGtV0dLyHO7gYpIpo/3BBh/wM=";
+  };
+
+  buildInputs = [
+    libsForQt5.qtbase
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qmake
+  ];
+
+  postPatch = ''
+    rm libqscintilla2_qt5.so
+    ln -s '${lib.getLib libsForQt5.qscintilla}/lib/libqscintilla2_qt5.so' .
+
+    substituteInPlace Xiasl.pro \
+      --replace-warn '/opt/$''${TARGET}' "$out"
+
+    substituteInPlace *.cpp \
+      --replace-quiet 'appInfo.filePath() + "/iasl"' '"${acpica-tools}/bin/iasl"' \
+      --replace-quiet 'appInfo.filePath() + "/acpidump"' '"${acpica-tools}/bin/acpidump"' \
+  '';
+
+  postInstall = ''
+    install -Dm644 icon.png "$out/share/pixmaps/xiasl.png"
+  '';
+
+  preFixup = ''
+    patchelf --add-rpath '${lib.makeLibraryPath [ libsForQt5.qscintilla ]}' "$out/bin/Xiasl"
+  '';
+
+  dontStrip = true; # https://github.com/NixOS/patchelf/issues/99#issuecomment-355536880
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "xiasl";
+      exec = "Xiasl";
+      icon = "xiasl";
+      desktopName = "Xiasl";
+      comment = "Cross-platform DSDT & SSDT IDE";
+      categories = [ "Development" "IDE" ];
+    })
+  ];
+
+  meta = {
+    description = "A cross-platform DSDT & SSDT IDE";
+    homepage = "https://github.com/ic005k/Xiasl";
+    downloadPage = "${finalAttrs.meta.homepage}/releases";
+    changelog = "${finalAttrs.meta.downloadPage}/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hacker1024 ];
+    mainProgram = "Xiasl";
+    platforms = with lib.platforms; linux ++ darwin;
+    broken = stdenv.hostPlatform.isDarwin; # Additional patching is required for Darwin.
+  };
+})
