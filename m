From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddm: init at 3.0.2
Date: Tue, 25 Feb 2025 16:43:00 +0000
Message-ID: <385063.patch.e31fc8776862@nixpkgs.nixlore.dev>
In-Reply-To: <385063@nixpkgs.nixlore.dev>
References: <385063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385063/commits/e31fc8776862ef12386acae57a6f2cdb6c53ceb1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddm/package.nix | 82 +++++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/dd/ddm/package.nix

diff --git a/pkgs/by-name/dd/ddm/package.nix b/pkgs/by-name/dd/ddm/package.nix
new file mode 100644
index 000000000000..ca3cc7af51ec
--- /dev/null
+++ b/pkgs/by-name/dd/ddm/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenvNoCC,
+  lib,
+  requireFile,
+  copyDesktopItems,
+  electron,
+  makeDesktopItem,
+  makeWrapper,
+  unzip,
+
+  campaigns ? [ ],
+  cubes ? [ ],
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ddm";
+  version = "3.0.2";
+
+  src = requireFile {
+    name = "DungeonDuelMonsters-linux-x64.zip";
+    hash = "sha256-APIFQC5k6J0K5Q/e5poW8wKGL67NUbqKTJL4Ohd1K18=";
+    url = "https://mikaygo.itch.io/ddm";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    unzip
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase =
+    ''
+      runHook preInstall
+
+      mkdir -p $out/{bin,share/icons/hicolor/512x512/apps,share/ddm}
+
+      mv -t $out/share/ddm/ ./resources/app/*
+      ln -s $out/share/ddm/icon.png $out/share/icons/hicolor/512x512/apps/ddm.png
+
+      makeWrapper ${lib.getExe electron} $out/bin/ddm \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --add-flags "$out/share/ddm"
+
+      # Install externally-downloaded campaign packs & cube lists
+    ''
+    + lib.concatMapStringsSep "\n" (campaignZip: ''
+      unzip "${campaignZip}" -d $out/share/ddm/campaigns/
+    '') campaigns
+    + lib.concatMapStringsSep "\n" (cubeFile: ''
+      cp "${cubeFile}" $out/share/ddm/cubes/
+    '') cubes
+    + ''
+
+      runHook postInstall
+    '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ddm";
+      desktopName = "Dungeon Duel Monsters";
+      comment = "A Tabletop Yugioh Experience";
+      exec = "ddm";
+      terminal = false;
+      icon = "ddm";
+    })
+  ];
+
+  meta = {
+    description = "Tabletop Yugioh Experience";
+    homepage = "https://dungeonduelmonsters.com";
+    changelog = "https://mikaygo.itch.io/ddm/devlog";
+    license = lib.licenses.unfree;
+    mainProgram = "ddm";
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.linux;
+  };
+})
