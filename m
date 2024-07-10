From: "Different" <github.shrubs231@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openvr-advanced-settings-steam: init at 5.8.11
Date: Wed, 10 Jul 2024 16:43:01 +0000
Message-ID: <326147.patch.8e31be10364c@nixpkgs.nixlore.dev>
In-Reply-To: <326147@nixpkgs.nixlore.dev>
References: <326147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326147/commits/8e31be10364c293933e5b9f2e09db451324ce9b2
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/tools/games/openvr-advanced-settings-steam/default.nix

diff --git a/pkgs/tools/games/openvr-advanced-settings-steam/default.nix b/pkgs/tools/games/openvr-advanced-settings-steam/default.nix
new file mode 100644
index 000000000000..dd71765c4b00
--- /dev/null
+++ b/pkgs/tools/games/openvr-advanced-settings-steam/default.nix
@@ -0,0 +1,36 @@
+{ lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "openvr-advanced-settings-steam";
+  version = "5.8.11";
+  commit = "72e91e9";
+  src = fetchurl {
+    url = "https://github.com/OpenVR-Advanced-Settings/OpenVR-AdvancedSettings/releases/download/v${version}/OpenVR_Advanced_Settings-${commit}-STEAM-x86_64.AppImage";
+    hash = "sha256-YDrj68//84tyyZyL0okUEzy3a+59nNwVoyTGToDpKpc=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    ls ${appimageContents} -l
+    install -Dm444 ${appimageContents}/AdvancedSettings.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/AdvancedSettings.desktop \
+      --replace 'Exec=AdvancedSettings' 'Exec=openvr-advanced-settings-steam --desktop-mode'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "Adds an overlay to the OpenVR dashboard that allows access to advanced settings and useful utilities";
+    homepage = "https://github.com/OpenVR-Advanced-Settings/OpenVR-AdvancedSettings";
+    changelog = "https://github.com/OpenVR-Advanced-Settings/OpenVR-AdvancedSettings/tree/v${version}";
+    license = licenses.gpl3Only;
+    mainProgram = "openvr-advanced-settings-steam";
+    maintainers = with maintainers; [ different ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
\ No newline at end of file
