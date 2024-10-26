From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minion: init at 3.0.12
Date: Sat, 26 Oct 2024 14:32:19 +0000
Message-ID: <350303.c2439603545@nixpkgs.nixlore.dev>
In-Reply-To: <350303@nixpkgs.nixlore.dev>
References: <350303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350303#issuecomment-2439603545
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
index 19cd5de8d478..a166e5d67679 100644
--- a/pkgs/by-name/mi/minion/package.nix
+++ b/pkgs/by-name/mi/minion/package.nix
@@ -2,23 +2,27 @@
   stdenvNoCC,
   lib,
   fetchzip,
-  openjdk22,
+  openjfx21,
+  openjdk21,
   makeDesktopItem,
-  javaPackages,
-  gsettings-desktop-schemas,
-  gtk3,
+  wrapGAppsHook3,
+  makeBinaryWrapper,
 }:
 
 let
-  openjfx = javaPackages.openjfx22.override { withWebKit = true; };
-  jdk = openjdk22.override (
-    prev:
-    prev
-    // {
-      enableJavaFX = true;
-      inherit openjfx;
-    }
-  );
+  openjfx = openjfx21.override { withWebKit = true; };
+  openjdk = openjdk21.override {
+    enableJavaFX = true;
+    inherit openjfx;
+  };
+
+  jvmArgs = [
+    "-cp $out/share/minion/lib"
+    "--add-exports=javafx.graphics/com.sun.javafx.css=ALL-UNNAMED"
+    "--add-exports=javafx.graphics/javafx.scene.image=ALL-UNNAMED"
+    "--add-opens=javafx.graphics/javafx.scene.image=ALL-UNNAMED"
+    "--add-opens=java.base/java.lang=ALL-UNNAMED"
+  ];
 in
 stdenvNoCC.mkDerivation rec {
   version = "3.0.12";
@@ -30,26 +34,24 @@ stdenvNoCC.mkDerivation rec {
     stripRoot = false;
   };
 
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    wrapGAppsHook3
+  ];
+
+  dontWrapGApps = true;
+
   installPhase = ''
-    mkdir -p "$out/bin"
-    mkdir -p "$out/lib/${pname}"
-    cp ./Minion-jfx.jar "$out/lib/${pname}/Minion-jfx.jar"
-    cp -r ./lib "$out/lib/${pname}/lib"
+    runHook preInstall
 
-    cat > "$out/bin/${pname}" << EOF
-    #!${stdenvNoCC.shell}
-    CLASSPATH="$out/lib"
-    XDG_DATA_DIRS="${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:XDG_DATA_DIRS"
-    exec ${lib.getExe jdk} \
-    --add-exports=javafx.graphics/com.sun.javafx.css=ALL-UNNAMED \
-    --add-exports=javafx.graphics/javafx.scene.image=ALL-UNNAMED \
-    --add-opens=javafx.graphics/javafx.scene.image=ALL-UNNAMED \
-    --add-opens=java.base/java.lang=ALL-UNNAMED \
-    -cp "$CLASSPATH ./lib" -jar "$out/lib/${pname}/Minion-jfx.jar" "\$@"
-    EOF
+    install -D Minion-jfx.jar "$out/share/minion/Minion-jfx.jar"
+    cp -r ./lib "$out/share/minion/"
 
-    chmod a+x "$out/bin/${pname}"
+    makeWrapper ${lib.getExe openjdk} $out/bin/minion \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "${lib.concatStringsSep " " jvmArgs} -jar $out/share/minion/Minion-jfx.jar"
 
+    runHook postInstall
   '';
 
   desktopItems = [
@@ -67,7 +69,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://minion.mmoui.com/";
     license = lib.licenses.unfree;
     platforms = lib.platforms.all;
-    mainProgram = minion;
+    mainProgram = "minion";
     maintainers = with lib.maintainers; [ patrickdag ];
   };
 }
```
