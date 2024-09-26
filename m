From: "Yassine" <yassinebenarbia980@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] edex-ui: init to 2.2.8
Date: Thu, 26 Sep 2024 01:41:10 +0000
Message-ID: <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
In-Reply-To: <344553@nixpkgs.nixlore.dev>
References: <344553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344553/commits/77adf02c89298085cee7c687edff72c7014140ff
X-GitHub-Login: yassinebenarbia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edex-ui/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ed/edex-ui/package.nix

diff --git a/pkgs/by-name/ed/edex-ui/package.nix b/pkgs/by-name/ed/edex-ui/package.nix
new file mode 100644
index 000000000000..38a078118a58
--- /dev/null
+++ b/pkgs/by-name/ed/edex-ui/package.nix
@@ -0,0 +1,34 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+appimageTools.wrapType2 rec {
+  pname = "edex-ui";
+  name = "eDEX-UI";
+  version = "2.2.8";
+  platform = "Linux-x86_64";
+  src = fetchurl {
+    url = "https://github.com/GitSquared/edex-ui/releases/download/v${version}/${name}-${platform}.AppImage";
+    hash = "sha256-yPKM1yHKAyygwZYLdWyj5k3EQaZDwy6vu3nGc7QC1oE=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/${pname}.png \
+    $out/share/icons/hicolor/512x512/apps/${pname}.png
+    substituteInPlace $out/share/applications/${pname}.desktop \
+    --replace 'Exec=AppRun' 'Exec=edex-ui %U'
+  '';
+
+  meta = {
+    description = "Customizable science fiction terminal emulator with advanced monitoring & touchscreen support.";
+    mainProgram = "edex-ui";
+    changelog = "https://github.com/GitSquared/edex-ui/releases/tag${version}";
+    homepage = "https://github.com/GitSquared/edex-ui";
+    license = lib.licenses.gpl3;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ yassinebenarbia ];
+  };
+}
