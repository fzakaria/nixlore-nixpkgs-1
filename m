From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabby-terminal-bin: init at 1.0.223
Date: Mon, 19 May 2025 13:45:51 +0000
Message-ID: <408724.patch.4d3fd91ab99e@nixpkgs.nixlore.dev>
In-Reply-To: <408724@nixpkgs.nixlore.dev>
References: <408724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408724/commits/4d3fd91ab99e8e65d79bd05ba14f7125357b5a74
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ta/tabby-terminal-bin/package.nix | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ta/tabby-terminal-bin/package.nix

diff --git a/pkgs/by-name/ta/tabby-terminal-bin/package.nix b/pkgs/by-name/ta/tabby-terminal-bin/package.nix
new file mode 100644
index 000000000000..46722605dbca
--- /dev/null
+++ b/pkgs/by-name/ta/tabby-terminal-bin/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  asar,
+}:
+let
+  pname = "tabby-terminal-bin";
+  version = "1.0.223";
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/Eugeny/tabby/releases/download/v${version}/tabby-${version}-linux-x64.AppImage";
+        hash = "sha256-qHHodFgRt+t1ACq9aSgn15PkZihpD084VP0A4YqZ95o=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://github.com/Eugeny/tabby/releases/download/v${version}/tabby-${version}-linux-arm64.AppImage";
+        hash = "sha256-fO8E9BKKV4GJFRuJX0Lza/8wGm46EIwd8F2ZGABoaqg=";
+      };
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "${pname}-${version}: ${stdenv.hostPlatform.system} is unsupported.");
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+    postExtract = ''
+      # Get rid of the autoupdater
+      ${asar}/bin/asar extract $out/resources/app.asar app
+      sed -i 's/async isUpdateAvailable.*/async isUpdateAvailable(updateInfo) { return false;/g' app/node_modules/electron-updater/out/AppUpdater.js
+      ${asar}/bin/asar pack app $out/resources/app.asar
+    '';
+  };
+
+in
+appimageTools.wrapAppImage {
+  inherit pname version;
+  src = appimageContents;
+
+  extraPkgs = pkgs: [ pkgs.hidapi ];
+
+  extraInstallCommands = ''
+    # Add desktop convencience stuff
+    install -Dm444 ${appimageContents}/tabby.desktop -t $out/share/applications
+    install -Dm444 ${appimageContents}/tabby.png -t $out/share/pixmaps
+    mv $out/bin/${pname} $out/bin/tabby
+    substituteInPlace $out/share/applications/tabby.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=tabby'
+  '';
+
+  meta = {
+    homepage = "https://tabby.sh";
+    description = "Terminal for the modern age";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pokon548
+    ];
+    # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
+    knownVulnerabilities = [ "Electron version 32 is EOL" ];
+    mainProgram = "tabby";
+  };
+}
