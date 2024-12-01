From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chatbox: init at 1.11.3
Date: Sun, 01 Dec 2024 09:38:41 +0000
Message-ID: <360718.patch.971b5999fa13@nixpkgs.nixlore.dev>
In-Reply-To: <360718@nixpkgs.nixlore.dev>
References: <360718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360718/commits/971b5999fa13280f90d5c59b78465baeaaba15b8
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatbox/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ch/chatbox/package.nix

diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
new file mode 100644
index 000000000000..158fdb567f8a
--- /dev/null
+++ b/pkgs/by-name/ch/chatbox/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "chatbox";
+  version = "1.11.3";
+
+  src = fetchurl {
+    url = "https://download.chatboxai.app/releases/Chatbox-${version}-x86_64.AppImage";
+    hash = "sha256-YMZsgbCkG/cZd77DOVZj6jVJDzWMcrt92soxyLNr2QI=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/xyz.chatboxapp.app.desktop $out/share/applications/chatbox.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/xyz.chatboxapp.app.png $out/share/icons/hicolor/512x512/apps/chatbox.png
+    substituteInPlace $out/share/applications/chatbox.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=chatbox' \
+      --replace-fail 'Icon=xyz.chatboxapp.app' 'Icon=chatbox'
+  '';
+
+  passthru.updateScript = ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl grep common-updater-scripts
+    version=$(curl -I -X GET https://chatboxai.app/install_chatbox/linux | grep -oP 'Chatbox-\K[0-9]+\.[0-9]+\.[0-9]+')
+    update-source-version chatbox $version
+  '';
+
+  meta = {
+    description = "AI client application and smart assistant";
+    homepage = "https://chatboxai.app";
+    downloadPage = "https://chatboxai.app/en#download";
+    changelog = "https://chatboxai.app/en/help-center/changelog";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ c31io ];
+    mainProgram = "chatbox";
+
+    # Help porting to other platforms :)
+    platforms = [ "x86_64-linux" ];
+  };
+}
