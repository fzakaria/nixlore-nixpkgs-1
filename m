From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Fri, 11 Oct 2024 20:35:04 +0000
Message-ID: <347984.patch.d6c3f8077967@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984/commits/d6c3f807796793721826d62793f936a67180191d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/xp/xp-pen-artist-pro-14-gen-2-driver/package.nix

diff --git a/pkgs/by-name/xp/xp-pen-artist-pro-14-gen-2-driver/package.nix b/pkgs/by-name/xp/xp-pen-artist-pro-14-gen-2-driver/package.nix
new file mode 100644
index 000000000000..9d1047778adc
--- /dev/null
+++ b/pkgs/by-name/xp/xp-pen-artist-pro-14-gen-2-driver/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  libusb1,
+  qt5,
+}:
+
+let
+  dataDir = "var/lib/xppenap14";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xp-pen-artist-pro-14-gen-2-driver";
+  version = "4.0.4-240815";
+
+  src = fetchurl {
+    url = "https://download01.xp-pen.com/file/2024/08/XPPenLinux${finalAttrs.version}.tar.gz";
+    hash = "sha256-Fd3Q3Z6UTmxU0DPfeyvf2hiNbiesIcl305NHmsjh1pk=";
+  };
+
+  buildInputs = [
+    libusb1
+    qt5.qtbase
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+    makeWrapper
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{opt,bin}
+
+    cp -r App/usr/lib/pentablet/{PenTablet,conf,doc,UI} $out/opt
+    cp -r App/lib $out/lib
+
+    sed -i 's#usr/lib/pentablet#${dataDir}#g' $out/opt/PenTablet
+
+    makeWrapper $out/opt/PenTablet $out/bin/PenTablet \
+      "''${qtWrapperArgs[@]}" \
+      --run 'if [ "$EUID" -ne 0 ]; then echo "Please run as root."; exit 1; fi' \
+      --run 'if [ ! -d /${dataDir} ]; then mkdir -p /${dataDir}; cp -r '$out'/opt/conf /${dataDir}; chmod u+w -R /${dataDir}; fi'
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.xp-pen.com/product/artist-pro-14-gen-2.html";
+    description = "Driver for XP-PEN Artist Pro 14 (Gen 2) drawing tablet";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ gepbird ];
+    license = lib.licenses.unfree;
+    mainProgram = "PenTablet";
+  };
+})
