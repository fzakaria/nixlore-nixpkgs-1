From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydralauncher: init at 3.2.3
Date: Thu, 10 Oct 2024 18:43:03 +0000
Message-ID: <347781.patch.b56d8d238fcf@nixpkgs.nixlore.dev>
In-Reply-To: <347781@nixpkgs.nixlore.dev>
References: <347781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347781/commits/b56d8d238fcf3a1b8941d0c3b8ccc431183f21cf
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydralauncher/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydralauncher/package.nix

diff --git a/pkgs/by-name/hy/hydralauncher/package.nix b/pkgs/by-name/hy/hydralauncher/package.nix
new file mode 100644
index 000000000000..a821386608bf
--- /dev/null
+++ b/pkgs/by-name/hy/hydralauncher/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  nix-update-script,
+}:
+let
+  pname = "hydralauncher";
+  version = "3.2.3";
+  src = fetchurl {
+    url = "https://github.com/hydralauncher/hydra/releases/download/v${version}/hydralauncher-${version}.AppImage";
+    hash = "sha256-iQL/xEyVgNfAeiz41sos8nbrGRxzQWR618EikPLS/Ig=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname src version; };
+in
+appimageTools.wrapType2 {
+  inherit pname src version;
+
+  extraInstallCommands = ''
+    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/hydralauncher.png \
+      $out/share/icons/hicolor/512x512/apps/hydralauncher.png
+
+    install -Dm644 ${appimageContents}/hydralauncher.desktop \
+      $out/share/applications/hydralauncher.desktop
+    substituteInPlace $out/share/applications/hydralauncher.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${placeholder "out"}/bin/hydralauncher'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Game launcher with its own embedded bittorrent client";
+    homepage = "https://github.com/hydralauncher/hydra";
+    changelog = "https://github.com/hydralauncher/hydra/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    mainProgram = "hydralauncher";
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
