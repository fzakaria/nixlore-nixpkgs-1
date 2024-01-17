From: "Enoz" <adudek013@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add WowUp-CF AppImage package
Date: Wed, 17 Jan 2024 21:20:25 +0000
Message-ID: <281635.patch.5f87552ec7fd@nixpkgs.nixlore.dev>
In-Reply-To: <281635@nixpkgs.nixlore.dev>
References: <281635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281635/commits/5f87552ec7fd2e4e294c537ed8af0a764f90870c
X-GitHub-Login: Enoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/wowup-cf/default.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/tools/games/wowup-cf/default.nix

diff --git a/pkgs/tools/games/wowup-cf/default.nix b/pkgs/tools/games/wowup-cf/default.nix
new file mode 100644
index 000000000000..bf30a2194b6a
--- /dev/null
+++ b/pkgs/tools/games/wowup-cf/default.nix
@@ -0,0 +1,38 @@
+{ lib, appimageTools, fetchurl }:
+
+let
+  version = "2.10.0";
+  pname = "wowup-cf";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/WowUp/WowUp.CF/releases/download/v${version}/WowUp-CF-${version}.AppImage";
+    hash = "sha256-u8rziod2RVSCaqSBgShqFeVrRo9MvHr7cCujSAYpULM=";
+  };
+
+  appimageContents = appimageTools.extractType1 { inherit name src; };
+in appimageTools.wrapType1 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "World of Warcraft addon updater with CurseForge support";
+    longDescription = ''
+    WowUp is the community centered World of Warcraft addon updater. We attempt to bring the addon community together in an easy to use updater application. We have an ever growing list of supported features.
+    '';
+    homepage = "https://wowup.io/";
+    downloadPage = "https://wowup.io/";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ enoz ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
+
