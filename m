From: "Nico Bellack" <nico@bellack.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] roomarranger: init at 10.0.1
Date: Mon, 24 Feb 2025 11:26:30 +0000
Message-ID: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
In-Reply-To: <384740@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740/commits/d6521f550362f4fa46bc389548acef0e66584c31
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roomarranger/package.nix | 91 ++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/ro/roomarranger/package.nix

diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
new file mode 100644
index 000000000000..4b0e2630dadd
--- /dev/null
+++ b/pkgs/by-name/ro/roomarranger/package.nix
@@ -0,0 +1,91 @@
+{
+  autoPatchelfHook,
+  copyDesktopItems,
+  fetchurl,
+  gtk3,
+  lib,
+  makeDesktopItem,
+  qt6,
+  stdenv,
+}:
+
+let
+  desktopItem = makeDesktopItem {
+    type = "Application";
+    exec = "roomarranger";
+    name = "roomarranger";
+    desktopName = "Room Arranger";
+    genericName = "Design your room, office, apartment, house.";
+    icon = "roomarranger-icon";
+    terminal = false;
+    categories = [ "Graphics" ];
+    mimeTypes = [
+      "application/com.roomarranger.project"
+      "application/com.roomarranger.object"
+    ];
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "roomarranger";
+  version = "10.0.1";
+
+  src = fetchurl {
+    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1001-linux64.tar.gz";
+    hash = "sha256-OwJSOfyTQinVKzrJftpFa5NN1kGweBezedpL2aE4LbE=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    gtk3
+    qt6.qt3d
+    qt6.qtwayland
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib $out/bin
+    cp -r rooarr-bin/* $out/lib/
+
+    # Delete bundled dynamic libraries that reference major Qt version 6
+    rm -f $out/lib/*.6
+
+    ln -s $out/lib/RoomArranger $out/bin/roomarranger
+
+    # Install application icons
+    icon_resolutions="16x16 32x32 48x48 64x64 128x128 256x256 512x512"
+    for res in $icon_resolutions; do
+      mkdir -p $out/share/icons/hicolor/$res/apps
+      cp rooarr-bin/icons/icon_$res.png $out/share/icons/hicolor/$res/apps/roomarranger-icon.png
+    done
+    mkdir -p $out/share/icons/hicolor/32x32/mimetypes
+    cp rooarr-bin/icons/raFileIcon32.png $out/share/icons/hicolor/32x32/mimetypes/application-com.roomarranger.project.png
+    cp rooarr-bin/icons/raFileObjectIcon32.png $out/share/icons/hicolor/32x32/mimetypes/application-com.roomarranger.object.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [ desktopItem ];
+
+  meta = {
+    description = "3D room planning software";
+    longDescription = ''
+      Room Arranger is a 3D room / apartment / floor planner with a simple user interface.
+      Free for 30 days. Updates are free.
+    '';
+    homepage = "https://www.roomarranger.com/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ bellackn ];
+    mainProgram = "roomarranger";
+    sourceProvenance = [
+      lib.sourceTypes.binaryNativeCode
+    ];
+  };
+}
