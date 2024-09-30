From: "RubikCubed" <spider@tilde.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cables: init at 0.3.2 Co-authored-by: h7x4 <h7x4@nani.wtf>
Date: Mon, 30 Sep 2024 07:53:45 +0000
Message-ID: <345452.patch.927c06e0aa52@nixpkgs.nixlore.dev>
In-Reply-To: <345452@nixpkgs.nixlore.dev>
References: <345452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345452/commits/927c06e0aa52fe7b33d8cc75bbc31bd164a3bb67
X-GitHub-Login: RubikCubed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cables/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ca/cables/package.nix

diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
new file mode 100644
index 000000000000..4ce71233cb19
--- /dev/null
+++ b/pkgs/by-name/ca/cables/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  stdenv,
+}:
+
+let
+  pname = "cables";
+  version = "0.3.2";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/cables-gl/cables_electron/releases/download/v${version}/cables-${version}-linux-x64.AppImage";
+    sha256 = "sha256-D5Bgg5D03FPQF2HKow4yehcqToo4dpPudBg0W4UnqFs=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+    postExtract = ''
+      substituteInPlace $out/${name}.desktop --replace 'Exec=AppRun' 'Exec=cables'
+    '';
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/cables
+
+    install -m 444 -D ${appimageContents}/${name}.desktop $out/share/applications/cables.desktop
+    install -m 444 -D ${appimageContents}/${name}.png $out/share/icons/hicolor/512x512/apps/cables.png
+  '';
+
+  meta = with lib; {
+    description = "Standalone version of cables, a tool for creating beautiful interactive content.";
+    homepage = "https://cables.gl";
+    changelog = "https://cables.gl/changelog";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rubikcubed ];
+    platforms = with platforms; linux ++ darwin ++ windows;
+    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
+    mainProgram = "cables";
+  };
+}
