From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiddler-everywhere: init at 6.1.0
Date: Tue, 18 Feb 2025 00:57:33 +0000
Message-ID: <382983.patch.91f3f39341ff@nixpkgs.nixlore.dev>
In-Reply-To: <382983@nixpkgs.nixlore.dev>
References: <382983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382983/commits/91f3f39341ff6b37fa00edd5651a9ba359ef934f
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fi/fiddler-everywhere/package.nix | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/fi/fiddler-everywhere/package.nix

diff --git a/pkgs/by-name/fi/fiddler-everywhere/package.nix b/pkgs/by-name/fi/fiddler-everywhere/package.nix
new file mode 100644
index 000000000000..f68ebd694158
--- /dev/null
+++ b/pkgs/by-name/fi/fiddler-everywhere/package.nix
@@ -0,0 +1,64 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  makeWrapper,
+  writeScript,
+}:
+
+let
+  pname = "fiddler-everywhere";
+  version = "6.1.0";
+
+  src = fetchurl {
+    url = "https://downloads.getfiddler.com/linux/fiddler-everywhere-${version}.AppImage";
+    hash = "sha256-fxGwOt/+3T7LDK69H/Nm1dyGiT588YhSR4D5xO36xKk=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+    postExtract = ''
+      substituteInPlace $out/fiddler-everywhere.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=fiddler-everywhere'
+    '';
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [ pkgs.icu ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/fiddler-everywhere.desktop $out/share/applications/fiddler-everywhere.desktop
+    for i in 16 24 32 48 64 96 128 256 512 1024; do
+      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/''${i}x''${i}/apps/fiddler-everywhere.png \
+        $out/share/icons/hicolor/''${i}x''${i}/apps/fiddler-everywhere.png
+    done
+    wrapProgram $out/bin/fiddler-everywhere --set DESKTOPINTEGRATION false
+  '';
+
+  passthru.updateScript = writeScript "update-fiddler-everywhere" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl pcre2 common-updater-scripts
+
+    set -eu -o pipefail
+
+    version="$(curl -si https://api.getfiddler.com/linux/latest-linux \
+      | grep -Fi 'Location:' \
+      | pcre2grep -o1 'https://downloads.getfiddler.com/linux/fiddler-everywhere-(([0-9]\.?)+).AppImage')"
+    update-source-version fiddler-everywhere "$version"
+  '';
+
+  meta = {
+    description = "Web debugging proxy by Telerik";
+    homepage = "https://www.telerik.com/fiddler/fiddler-everywhere";
+    downloadPage = "https://www.telerik.com/download/fiddler-everywhere";
+    changelog = "https://www.telerik.com/support/whats-new/fiddler-everywhere/release-history";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ RoGreat ];
+    mainProgram = "fiddler-everywhere";
+    platforms = [ "x86_64-linux" ];
+  };
+}
