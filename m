From: "Joseph Finlayson" <joseph.finlayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] simplenote: init at version 2.22.2
Date: Wed, 15 Jan 2025 07:53:31 +0000
Message-ID: <373955.patch.3fc874581fd7@nixpkgs.nixlore.dev>
In-Reply-To: <373955@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955/commits/3fc874581fd7261446cbdc7c86f23327b313ac88
X-GitHub-Login: josephfinlayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/si/simplenote/package.nix

Co-authored-by: David Chocholatý <chocholaty.david@protonmail.com>

simplenote: init at version 2.22.2
---
 pkgs/by-name/si/simplenote/package.nix | 56 ++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/si/simplenote/package.nix

diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
new file mode 100644
index 000000000000..976f7b73c9b1
--- /dev/null
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -0,0 +1,56 @@
+{
+  appimageTools,
+  lib,
+  fetchurl,
+  nix-update-script,
+  makeDesktopItem,
+}:
+
+let
+  pname = "simplenote";
+  version = "2.22.2";
+
+  src = fetchurl {
+    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${version}/Simplenote-linux-${version}-x86_64.AppImage";
+    sha512 = "4aTMCbnURlJqgZqSqU/b3HTaWDp3FzFhWcES1ANxElNumfUs7IBdCGroyiumBUbQQb+4NG+Yj0kCKuVBjVXZXQ==";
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
+      --replace-warn 'Exec=AppRun' 'Exec=${pname}'
+
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      libsecret
+      libnotify
+      libappindicator-gtk3
+    ];
+
+  desktopItems = [
+  makeDesktopItem
+    {
+      name = pname;
+      exec = pname;
+      icon = "simplenote";
+      description = "The simplest way to keep notes";
+    }
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "The simplest way to keep notes";
+    homepage = "https://github.com/Automattic/simplenote-electron";
+    license = licenses.gpl2Plus;
+    platforms = [ "x86_64-linux" ];
+  };
+}
