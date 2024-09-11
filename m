From: "Anthony Rodriguez" <anthony@nezia.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awakened-poe-trade: init at 3.25.102
Date: Wed, 11 Sep 2024 21:09:20 +0000
Message-ID: <341252.patch.4c8f86f68152@nixpkgs.nixlore.dev>
In-Reply-To: <341252@nixpkgs.nixlore.dev>
References: <341252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341252/commits/4c8f86f6815299c27b7562833a16ec2fa7c14b13
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/aw/awakened-poe-trade/package.nix | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/aw/awakened-poe-trade/package.nix

diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
new file mode 100644
index 000000000000..f4516432fe4e
--- /dev/null
+++ b/pkgs/by-name/aw/awakened-poe-trade/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  appimageTools,
+  makeWrapper,
+  electron,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "awakened-poe-trade";
+  version = "3.25.102";
+
+  src = fetchurl {
+    url = "https://github.com/SnosMe/awakened-poe-trade/releases/download/v${version}/Awakened-PoE-Trade-${version}.AppImage";
+    hash = "sha256-lcdKJ+B8NQmyMsv+76+eeESSrfR/7Mq6svO5VKaoNUY=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    name = "${pname}-${version}";
+    inherit src;
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share/awakened-poe-trade $out/share/applications
+
+    cp -a ${appimageContents}/{locales,resources} $out/share/awakened-poe-trade
+    cp -a ${appimageContents}/awakened-poe-trade.desktop $out/share/applications/
+    cp -a ${appimageContents}/usr/share/icons $out/share
+
+    substituteInPlace $out/share/applications/awakened-poe-trade.desktop \
+    --replace-fail 'Exec=AppRun' 'Exec=awakened-poe-trade'
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+        makeWrapper ${lib.getExe electron} $out/bin/awakened-poe-trade \
+    --add-flags $out/share/awakened-poe-trade/resources/app.asar \
+    --prefix LD_LIBRARY_PATH : "${
+      lib.makeLibraryPath [
+        xorg.libXtst
+        xorg.libXt
+      ]
+    }"
+  '';
+
+  meta = {
+    description = "Path of Exile trading app for price checking";
+    homepage = "https://github.com/SnosMe/awakened-poe-trade";
+    changelog = "https://github.com/SnosMe/awakened-poe-trade/releases/tag/v${version}";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.nezia ];
+    platforms = lib.platforms.linux;
+    mainProgram = "awakened-poe-trade";
+  };
+}
