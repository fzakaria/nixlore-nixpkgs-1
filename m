From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfie: init at 4.2
Date: Wed, 19 Jun 2024 12:04:59 +0000
Message-ID: <321007.patch.920eac097f5c@nixpkgs.nixlore.dev>
In-Reply-To: <321007@nixpkgs.nixlore.dev>
References: <321007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321007/commits/920eac097f5c355adc0321d44f24032b1faa38a7
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfie/package.nix | 51 ++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/gf/gfie/package.nix

diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
new file mode 100644
index 000000000000..acd0a99a4de4
--- /dev/null
+++ b/pkgs/by-name/gf/gfie/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  qt5,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gfie";
+  version = "4.2";
+
+  src = fetchurl {
+    url = "http://greenfishsoftware.org/dl/gfie/gfie-${finalAttrs.version}.deb";
+    hash = "sha256-hyL0t66jRTVF1Hq2FRUobsfjLGmYgsMGDE/DBdoXhCI=";
+  };
+
+  unpackCmd = "dpkg -x $curSrc source";
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = with qt5; [
+    qtbase
+    qtsvg
+    qtwebengine
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv usr/share opt $out
+    ln -s $out/opt/gfie-${finalAttrs.version}/gfie $out/bin/gfie
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Powerful open source image editor, especially suitable for creating icons, cursors, animations and icon libraries";
+    homepage = "http://greenfishsoftware.org/gfie.php";
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "gfie";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
