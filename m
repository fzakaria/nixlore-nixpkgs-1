From: "Mike A." <git@mikealmel.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deskthing: init at 0.11.17
Date: Mon, 12 May 2025 18:46:26 +0000
Message-ID: <406532.patch.acc76d9fc195@nixpkgs.nixlore.dev>
In-Reply-To: <406532@nixpkgs.nixlore.dev>
References: <406532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406532/commits/acc76d9fc195f8df20a6a0d8d74322744abf6c7e
X-GitHub-Login: malmeloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskthing/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/de/deskthing/package.nix

diff --git a/pkgs/by-name/de/deskthing/package.nix b/pkgs/by-name/de/deskthing/package.nix
new file mode 100644
index 000000000000..76bfc57fafaa
--- /dev/null
+++ b/pkgs/by-name/de/deskthing/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  makeDesktopItem,
+  imagemagick,
+}:
+let
+  pname = "deskthing";
+  version = "0.11.17";
+
+  src = fetchurl {
+    url = "https://github.com/ItsRiprod/${pname}/releases/download/v${version}/deskthing-linux-${version}-setup.AppImage";
+    hash = "sha256-BdWibxt3vHHlBzUST5fMW9H+pnejf5kcl/E8fxwg2nE=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+
+    # install "0x0" icon as 512x512
+    install -m 444 -D \
+      ${appimageContents}/usr/share/icons/hicolor/0x0/apps/deskthing.png \
+      $out/share/icons/hicolor/512x512/apps/deskthing.png
+  '';
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      vips
+    ];
+
+  meta = {
+    homepage = "https://deskthing.app/";
+    downloadPage = "https://github.com/ItsRiprod/deskthing/releases/";
+    description = "DeskThing desktop companion app";
+    mainProgram = "deskthing";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malmeloo ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
