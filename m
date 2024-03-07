From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] treewide: refactor to use darwin.installBinaryPackage (zoom-us)
Date: Thu, 07 Mar 2024 05:14:52 +0000
Message-ID: <293961.patch.0961514c8e64@nixpkgs.nixlore.dev>
In-Reply-To: <293961@nixpkgs.nixlore.dev>
References: <293961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293961/commits/0961514c8e6433a1a5f9f47de5ddaca7ec5acfec
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/zoom-us/default.nix    | 136 ++++++++----------
 1 file changed, 61 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index dcd573e69d30..8adeaab19ec3 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -3,8 +3,7 @@
 , fetchurl
 , pipewire
 , makeWrapper
-, xar
-, cpio
+, darwin
   # Dynamic libraries
 , alsa-lib
 , atk
@@ -112,81 +111,10 @@ let
     libkrb5
   ] ++ lib.optional (pulseaudioSupport) libpulseaudio);
 
-in
-stdenv.mkDerivation rec {
   pname = "zoom";
   version = versions.${system} or throwSystem;
-
   src = srcs.${system} or throwSystem;
-
-  dontUnpack = stdenv.isLinux;
-  unpackPhase = lib.optionalString stdenv.isDarwin ''
-    xar -xf $src
-    zcat < zoomus.pkg/Payload | cpio -i
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.isDarwin [
-    xar
-    cpio
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    ${rec {
-      aarch64-darwin = ''
-        mkdir -p $out/Applications
-        cp -R zoom.us.app $out/Applications/
-      '';
-      # darwin steps same on both architectures
-      x86_64-darwin = aarch64-darwin;
-      x86_64-linux = ''
-        mkdir $out
-        tar -C $out -xf $src
-        mv $out/usr/* $out/
-      '';
-    }.${system} or throwSystem}
-    runHook postInstall
-  '';
-
-  postFixup = lib.optionalString stdenv.isLinux ''
-    # Desktop File
-    substituteInPlace $out/share/applications/Zoom.desktop \
-        --replace "Exec=/usr/bin/zoom" "Exec=$out/bin/zoom"
-
-    for i in aomhost zopen zoom ZoomLauncher; do
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/opt/zoom/$i
-    done
-
-    # ZoomLauncher sets LD_LIBRARY_PATH before execing zoom
-    # IPC breaks if the executable name does not end in 'zoom'
-    mv $out/opt/zoom/zoom $out/opt/zoom/.zoom
-    makeWrapper $out/opt/zoom/.zoom $out/opt/zoom/zoom \
-      --prefix LD_LIBRARY_PATH ":" ${libs}
-
-    rm $out/bin/zoom
-    # Zoom expects "zopen" executable (needed for web login) to be present in CWD. Or does it expect
-    # everybody runs Zoom only after cd to Zoom package directory? Anyway, :facepalm:
-    # Clear Qt paths to prevent tripping over "foreign" Qt resources.
-    # Clear Qt screen scaling settings to prevent over-scaling.
-    makeWrapper $out/opt/zoom/ZoomLauncher $out/bin/zoom \
-      --chdir "$out/opt/zoom" \
-      --unset QML2_IMPORT_PATH \
-      --unset QT_PLUGIN_PATH \
-      --unset QT_SCREEN_SCALE_FACTORS \
-      --prefix PATH : ${lib.makeBinPath [ coreutils glib.dev pciutils procps util-linux ]} \
-      --prefix LD_LIBRARY_PATH ":" ${libs}
-
-    # Backwards compatiblity: we used to call it zoom-us
-    ln -s $out/bin/{zoom,zoom-us}
-  '';
-
-  # already done
-  dontPatchELF = true;
-
-  passthru.updateScript = ./update.sh;
+  updateScript = ./update.sh;
 
   meta = with lib; {
     homepage = "https://zoom.us/";
@@ -197,4 +125,62 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ danbst tadfisher ];
     mainProgram = "zoom";
   };
-}
+
+  linux = stdenv.mkDerivation {
+    dontUnpack = true;
+    dontPatchELF = true; # already done
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir $out
+      tar -C $out -xf $src
+      mv $out/usr/* $out/
+      runHook postInstall
+    '';
+
+    postFixup = lib.optionalString stdenv.isLinux ''
+      # Desktop File
+      substituteInPlace $out/share/applications/Zoom.desktop \
+          --replace "Exec=/usr/bin/zoom" "Exec=$out/bin/zoom"
+
+      for i in aomhost zopen zoom ZoomLauncher; do
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/opt/zoom/$i
+      done
+
+      # ZoomLauncher sets LD_LIBRARY_PATH before execing zoom
+      # IPC breaks if the executable name does not end in 'zoom'
+      mv $out/opt/zoom/zoom $out/opt/zoom/.zoom
+      makeWrapper $out/opt/zoom/.zoom $out/opt/zoom/zoom \
+        --prefix LD_LIBRARY_PATH ":" ${libs}
+
+      rm $out/bin/zoom
+      # Zoom expects "zopen" executable (needed for web login) to be present in CWD. Or does it expect
+      # everybody runs Zoom only after cd to Zoom package directory? Anyway, :facepalm:
+      # Clear Qt paths to prevent tripping over "foreign" Qt resources.
+      # Clear Qt screen scaling settings to prevent over-scaling.
+      makeWrapper $out/opt/zoom/ZoomLauncher $out/bin/zoom \
+        --chdir "$out/opt/zoom" \
+        --unset QML2_IMPORT_PATH \
+        --unset QT_PLUGIN_PATH \
+        --unset QT_SCREEN_SCALE_FACTORS \
+        --prefix PATH : ${lib.makeBinPath [ coreutils glib.dev pciutils procps util-linux ]} \
+        --prefix LD_LIBRARY_PATH ":" ${libs}
+
+      # Backwards compatiblity: we used to call it zoom-us
+      ln -s $out/bin/{zoom,zoom-us}
+    '';
+
+    passthru.updateScript = updateScript;
+  };
+
+  darwin' = darwin.installBinaryPackage {
+    inherit pname version src meta;
+    appName = "zoom.us.app";
+    passthru.updateScript = updateScript;
+  };
+in
+if stdenv.isDarwin
+then darwin'
+else linux
