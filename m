From: "Jacob Koziej" <jacobkoziej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scopy: init at 2.0.0
Date: Tue, 01 Jul 2025 21:16:36 +0000
Message-ID: <421614.patch.050b2a1f1ba4@nixpkgs.nixlore.dev>
In-Reply-To: <421614@nixpkgs.nixlore.dev>
References: <421614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421614/commits/050b2a1f1ba4cb119da0dd499a976b08c466a8f2
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scopy/package.nix | 64 +++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/sc/scopy/package.nix

diff --git a/pkgs/by-name/sc/scopy/package.nix b/pkgs/by-name/sc/scopy/package.nix
new file mode 100644
index 000000000000..97864d97ed64
--- /dev/null
+++ b/pkgs/by-name/sc/scopy/package.nix
@@ -0,0 +1,64 @@
+{
+  appimageTools,
+  fetchzip,
+  lib,
+  stdenv,
+}:
+
+let
+  pname = "scopy";
+  version = "2.0.0";
+
+  src =
+    let
+      linuxArch =
+        let
+          inherit (stdenv.hostPlatform) linuxArch;
+
+        in
+        if linuxArch != "armv7a" then linuxArch else "armhf";
+
+      base = "Scopy-v${version}-Linux-${linuxArch}";
+
+      src = fetchzip {
+        url = "https://github.com/analogdevicesinc/scopy/releases/download/v${version}/${base}-AppImage.zip";
+        hash = "sha256-MoJPeAo3CLRdA2TCTBUVdJ4AAfSYurqmUsLh8ZW84BQ=";
+      };
+
+    in
+    "${src}/${base}.AppImage";
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname;
+    inherit version;
+    inherit src;
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname;
+  inherit version;
+  inherit src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/scopy.desktop \
+      $out/share/applications/scopy.desktop
+
+    install -m 444 -D ${appimageContents}/scopy.png \
+      $out/share/icons/hicolor/512x512/apps/scopy.png
+  '';
+
+  meta = with lib; {
+    homepage = "https://analogdevicesinc.github.io/scopy/";
+    description = "Software oscilloscope and signal analysis toolset";
+    license = licenses.gpl3Plus;
+    platforms = [
+      "aarch64-linux"
+      "armv7a-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with maintainers; [
+      jacobkoziej
+    ];
+  };
+}
