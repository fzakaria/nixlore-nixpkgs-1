From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minion: init at 3.0.12
Date: Mon, 21 Oct 2024 18:59:27 +0000
Message-ID: <350303.patch.1f24e9b5f5ac@nixpkgs.nixlore.dev>
In-Reply-To: <350303@nixpkgs.nixlore.dev>
References: <350303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350303/commits/1f24e9b5f5ac6b23b0024543c78abe0f9dca1013
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minion/package.nix | 76 ++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/mi/minion/package.nix

diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
new file mode 100644
index 000000000000..03f964b27740
--- /dev/null
+++ b/pkgs/by-name/mi/minion/package.nix
@@ -0,0 +1,76 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+  openjfx21,
+  openjdk21,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  makeBinaryWrapper,
+}:
+
+let
+  openjfx_jdk = openjfx21.override { withWebKit = true; };
+  openjdk = openjdk21.override {
+    enableJavaFX = true;
+    inherit openjfx_jdk;
+  };
+
+  jvmArgs = [
+    "-cp $out/share/minion/lib"
+    "--add-exports=javafx.graphics/com.sun.javafx.css=ALL-UNNAMED"
+    "--add-exports=javafx.graphics/javafx.scene.image=ALL-UNNAMED"
+    "--add-opens=javafx.graphics/javafx.scene.image=ALL-UNNAMED"
+    "--add-opens=java.base/java.lang=ALL-UNNAMED"
+  ];
+in
+stdenvNoCC.mkDerivation rec {
+  version = "3.0.12";
+  pname = "minion";
+
+  src = fetchzip {
+    url = "https://cdn.mmoui.com/minion/v3/Minion${version}-java.zip";
+    hash = "sha256-KjSj3TBMY3y5kgIywtIDeil0L17dau/Rb2HuXAulSO8=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    wrapGAppsHook3
+  ];
+
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D Minion-jfx.jar "$out/share/minion/Minion-jfx.jar"
+    cp -r ./lib "$out/share/minion/"
+
+    makeWrapper ${lib.getExe openjdk} $out/bin/minion \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "${lib.concatStringsSep " " jvmArgs} -jar $out/share/minion/Minion-jfx.jar"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "minion";
+      exec = "minion";
+      comment = "MMO Addon manager for Elder Scrolls Online and World of Warcraft";
+      desktopName = "Minion";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    description = "Addon manager for World of Warcraft and The Elder Scrolls Online";
+    homepage = "https://minion.mmoui.com/";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    mainProgram = "minion";
+    maintainers = with lib.maintainers; [ patrickdag ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+}
