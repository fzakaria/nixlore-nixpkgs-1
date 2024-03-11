From: "charles37" <charles37@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] appium-inspector: init at 2024.3.1
Date: Mon, 11 Mar 2024 21:06:11 +0000
Message-ID: <295120.patch.02c4750ed82c@nixpkgs.nixlore.dev>
In-Reply-To: <295120@nixpkgs.nixlore.dev>
References: <295120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295120/commits/02c4750ed82cdbac1e51a6a3140be99188c4ae53
X-GitHub-Login: charles37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new package for Appium Inspector, a GUI inspector for mobile apps.

Appium Inspector is a powerful tool for inspecting and debugging mobile
applications using the Appium automation framework. This commit adds a
new derivation to package version 2024.3.1 of Appium Inspector for
Nixpkgs.

The derivation fetches the AppImage release from the official GitHub
repository and wraps it using  to create a Nix-compatible
package. The necessary desktop file and icon are extracted from the
AppImage and installed into the appropriate locations.

The package is currently only available for the  platform.
---
 pkgs/by-name/ap/appium-inspector/package.nix | 35 ++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ap/appium-inspector/package.nix

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
new file mode 100644
index 000000000000..5a80bd238c56
--- /dev/null
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -0,0 +1,35 @@
+{ appimageTools, fetchurl, lib }:
+
+let
+  pname = "appium-inspector";
+  version = "2024.3.1";
+
+  src = fetchurl {
+    url = "https://github.com/appium/appium-inspector/releases/download/v${version}/Appium-Inspector-linux-${version}.AppImage";
+    hash = "sha256-ua0Tnjp+evG5dwVIzHyG4eG3WQEMQLedZHLX7hxlWSo=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/appium-inspector.desktop -t $out/share/applications/
+    install -m 444 -D ${appimageContents}/appium-inspector.png -t $out/share/icons/hicolor/512x512/apps/
+    substituteInPlace $out/share/applications/appium-inspector.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "A GUI inspector for mobile apps and more, powered by a (separately installed) Appium server";
+    homepage = "https://github.com/appium/appium-inspector";
+    changelog = "https://github.com/appium/appium-inspector/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bprevor ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
