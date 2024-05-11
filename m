From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inav-blackbox-explorer: init at 7.0.1
Date: Sat, 11 May 2024 10:25:39 +0000
Message-ID: <310813.patch.635d845da325@nixpkgs.nixlore.dev>
In-Reply-To: <310813@nixpkgs.nixlore.dev>
References: <310813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310813/commits/635d845da3253d9c0b133f5498fac4e0a185fcc6
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/inav-blackbox-explorer/package.nix     | 89 +++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/in/inav-blackbox-explorer/package.nix

diff --git a/pkgs/by-name/in/inav-blackbox-explorer/package.nix b/pkgs/by-name/in/inav-blackbox-explorer/package.nix
new file mode 100644
index 000000000000..2c30a4db5ff9
--- /dev/null
+++ b/pkgs/by-name/in/inav-blackbox-explorer/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeDesktopItem,
+  copyDesktopItems,
+  nwjs084,
+  wrapGAppsHook3,
+  gsettings-desktop-schemas,
+  gtk3,
+  nwjs-ffmpeg-prebuilt,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "inav-blackbox-explorer";
+  version = "7.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/iNavFlight/blackbox-log-viewer/releases/download/${version}/INAV-BlackboxExplorer_linux64_${version}.tar.gz";
+    hash = "sha256-HiBXFOPQh/zOAbfF8UXVRiB0bCoHdZsfgD2cvmuiuQs=";
+  };
+
+  postUnpack = ''
+    find -name "lib*.so" -delete
+    find -name "lib*.so.*" -delete
+  '';
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gsettings-desktop-schemas
+    gtk3
+  ];
+
+  installPhase =
+    let
+      icon = fetchurl {
+        url = "https://github.com/iNavFlight/blackbox-log-viewer/blob/${version}/images/inav_icon_128.png?raw=true";
+        hash = "sha256-ZCl1BSIic5eyqrHbwW1XaSqJ3BYi7PObOTAnRzQ913s=";
+      };
+
+      # due to the way we invoke nw, rpaths won't work properly
+      ld_library_path = lib.makeLibraryPath [ nwjs-ffmpeg-prebuilt ];
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin \
+              $out/opt/${pname}
+
+      cp -r * $out/opt/${pname}/
+      install -m 444 -D ${icon} $out/share/icons/hicolor/128x128/apps/${pname}.png
+
+      chmod +x $out/opt/${pname}/inav-blackbox-explorer
+      makeWrapper ${nwjs084}/bin/nw $out/bin/${pname} \
+                  --add-flags $out/opt/${pname} \
+                  --suffix LD_LIBRARY_PATH : ${ld_library_path}
+
+      runHook postInstall
+    '';
+
+  desktopItems = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    icon = pname;
+    comment = "INAV blackbox explorer";
+    desktopName = "INAV blackbox explorer";
+    genericName = "INAV blackbox explorer";
+  };
+
+  meta = {
+    description = "INAV blackbox viewer for analyzing flight characteristics";
+    mainProgram = "inav-blackbox-explorer";
+    longDescription = ''
+      This tool allows you to open logs recorded by INAV's Blackbox feature.
+      You can seek through the log to examine graphed values at each timestep.
+      If you have a flight video, you can load that in as well and it'll be played behind the log.
+      You can export the graphs as a WebM video to share with others.
+    '';
+    homepage = "https://github.com/iNavFlight/blackbox-log-viewer";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ilya-epifanov ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
