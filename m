From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blheli-cohfigurator: init at 1.2.0
Date: Sat, 11 May 2024 10:35:52 +0000
Message-ID: <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
In-Reply-To: <310820@nixpkgs.nixlore.dev>
References: <310820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310820/commits/11f6bc1128c30e1cab9c0afd1d27d7e07cda54f3
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/blheli-configurator/package.nix        | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/bl/blheli-configurator/package.nix

diff --git a/pkgs/by-name/bl/blheli-configurator/package.nix b/pkgs/by-name/bl/blheli-configurator/package.nix
new file mode 100644
index 000000000000..a88f8b827fec
--- /dev/null
+++ b/pkgs/by-name/bl/blheli-configurator/package.nix
@@ -0,0 +1,60 @@
+{ lib, stdenv, fetchurl, unzip, makeDesktopItem, copyDesktopItems, nwjs084, wrapGAppsHook3, gsettings-desktop-schemas, gtk3 }:
+
+stdenv.mkDerivation rec {
+  pname = "blheli-configurator";
+  version = "1.2.0";
+  src = fetchurl {
+    url = "https://github.com/blheli-configurator/blheli-configurator/releases/download/${version}/BLHeli-Configurator_linux64_${version}.zip";
+    hash = "sha256-apsBkROv2JATEOfpT7Pjr2N+idK2EJpKRQFRLJzs3tM=";
+  };
+
+  # remove large unneeded files
+  postUnpack = ''
+    find -name "lib*.so" -delete
+    find -name "lib*.so.*" -delete
+  '';
+
+  nativeBuildInputs = [ copyDesktopItems wrapGAppsHook3 unzip ];
+
+  buildInputs = [ gsettings-desktop-schemas gtk3 ];
+
+  installPhase = let
+    icon = fetchurl {
+      url = "https://raw.githubusercontent.com/blheli-configurator/blheli-configurator/1.2.0/images/icon_128.png";
+      hash = "sha256-D4BgVAU89Nu2IE7dZFf4aKU+iHEEf1sMxZ5+gUmUsYI=";
+    };
+  in ''
+    runHook preInstall
+    mkdir -p $out/bin \
+             $out/opt/${pname}
+
+    cp -r . $out/opt/${pname}/
+    install -m 444 -D ${icon} $out/share/icons/hicolor/128x128/apps/${pname}.png
+
+    makeWrapper ${nwjs084}/bin/nw $out/bin/${pname} \
+                --add-flags $out/opt/${pname}/${pname}
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      comment = "BLHeli configuration tool";
+      desktopName = "BLHeli Configurator";
+      genericName = "BLHeli ESC configuration tool";
+    })
+  ];
+
+  meta = with lib; {
+    description = "An application for flashing and configuration of BLHeli firmware";
+    mainProgram = "blheli-configurator";
+    homepage = "https://github.com/blheli-configurator/blheli-configurator";
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    license = licenses.gpl3;
+    maintainers = [ maintainers.ilya-epifanov ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
