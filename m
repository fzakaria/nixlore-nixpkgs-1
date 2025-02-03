From: "gunnar" <gunnarhovik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exiled-exchange-2: init at 0.9.4
Date: Mon, 03 Feb 2025 00:51:01 +0000
Message-ID: <378980.patch.87a30e12c58b@nixpkgs.nixlore.dev>
In-Reply-To: <378980@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980/commits/87a30e12c58b85c8e57fafa6ae55f281cf4c43e2
X-GitHub-Login: Guno327
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exiled-exchange-2/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ex/exiled-exchange-2/package.nix

diff --git a/pkgs/by-name/ex/exiled-exchange-2/package.nix b/pkgs/by-name/ex/exiled-exchange-2/package.nix
new file mode 100644
index 000000000000..95ec7589a9fc
--- /dev/null
+++ b/pkgs/by-name/ex/exiled-exchange-2/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+  nix-update-script,
+}:
+let
+  version = "0.9.4";
+  pname = "exiled-exchange-2";
+
+  src = fetchurl {
+    url = "https://github.com/Kvan7/Exiled-Exchange-2/releases/download/v${version}/Exiled-Exchange-2-${version}.AppImage";
+    sha256 = "sha256-RhidU7W5aIvl1958FIoQlmni9JLYe/iKI7gkfqO5oEs=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+
+  desktopItem = makeDesktopItem {
+    name = "exiled-exchange-2";
+    exec = "exiled-exchange-2";
+    icon = "exiled-exchange-2";
+    type = "Application";
+    comment = "Path of Exile 2 overlay";
+    desktopName = "Exiled Exchange 2";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  extraInstallCommands = ''
+    install -m 444 -D ${desktopItem}/share/applications/exiled-exchange-2.desktop $out/share/applications/exiled-exchange-2.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/exiled-exchange-2.png \
+       $out/share/icons/hicolor/512x512/apps/exiled-exchange-2.png
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "exiled-exchange-2";
+    description = "Path of Exile 2 overlay program";
+    homepage = "https://github.com/Kvan7/Exiled-Exchange-2";
+    downloadPage = "https://kvan7.github.io/Exiled-Exchange-2/download";
+    changelog = "https://github.com/Kvan7/Exiled-Exchange-2/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guno327 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
