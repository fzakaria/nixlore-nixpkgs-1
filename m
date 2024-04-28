From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] responsively-app: init at 1.15.0
Date: Sun, 28 Apr 2024 11:49:28 +0000
Message-ID: <307444.patch.49231056f93f@nixpkgs.nixlore.dev>
In-Reply-To: <307444@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444/commits/49231056f93f90709e8496df0d05edb172775b51
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/responsively-app/package.nix | 38 ++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/re/responsively-app/package.nix

diff --git a/pkgs/by-name/re/responsively-app/package.nix b/pkgs/by-name/re/responsively-app/package.nix
new file mode 100644
index 000000000000..bcceee1f6f71
--- /dev/null
+++ b/pkgs/by-name/re/responsively-app/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "responsively-app";
+  version = "1.15.0";
+
+  src = fetchurl {
+    url = "https://github.com/responsively-org/responsively-app-releases/releases/download/v${version}/ResponsivelyApp-${version}.AppImage";
+    hash = "sha256-BkljY8Il45A2JbsLgQbjsxCy0lnFZvtpc5HzvI1nwWk=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/responsivelyapp.desktop $out/share/applications/responsivelyapp.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/responsivelyapp.png \
+      $out/share/icons/hicolor/512x512/apps/responsivelyapp.png
+    substituteInPlace $out/share/applications/responsivelyapp.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Modified web browser that helps in responsive web development";
+    mainProgram = "responsively-desktop";
+    homepage = "https://responsively.app/";
+    changelog = "https://github.com/responsively-org/responsively-app/releases/tag/v${version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
