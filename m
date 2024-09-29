From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] signal-desktop: format
Date: Sun, 29 Sep 2024 10:32:14 +0000
Message-ID: <345265.patch.8d018f0e0725@nixpkgs.nixlore.dev>
In-Reply-To: <345265@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265/commits/8d018f0e07257ef7d7d5a3634cd4202d172a70af
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/si/signal-desktop-bin/generic.nix | 113 +++++++++---------
 1 file changed, 59 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 0c646c334d9d..c047818d33ed 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -130,15 +130,17 @@ stdenv.mkDerivation rec {
     # during `fetchurl` to ensure that the build doesn’t cache the
     # unlicensed emoji files, but the rest of the work is done in the
     # main derivation.
-    postFetch = ''
-      ${extractPkg}
-    '' + lib.optionalString (!withUnfree) ''
-      asar extract "$out/${libdir}/resources/app.asar" $out/asar-contents
-      rm -r \
-        "$out/${libdir}/resources/app.asar"{,.unpacked} \
-        $out/asar-contents/images/emoji-sheet-32.webp \
-        $out/asar-contents/images/emoji-sheet-64.webp
-    '';
+    postFetch =
+      ''
+        ${extractPkg}
+      ''
+      + lib.optionalString (!withUnfree) ''
+        asar extract "$out/${libdir}/resources/app.asar" $out/asar-contents
+        rm -r \
+          "$out/${libdir}/resources/app.asar"{,.unpacked} \
+          $out/asar-contents/images/emoji-sheet-32.webp \
+          $out/asar-contents/images/emoji-sheet-64.webp
+      '';
   };
 
   nativeBuildInputs = [
@@ -207,53 +209,56 @@ stdenv.mkDerivation rec {
     rsync -a --chmod=+w $src/ .
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib
-
-    mv usr/share $out/share
-    mv "${libdir}" "$out/lib/signal-desktop"
-
-    # Symlink to bin
-    mkdir -p $out/bin
-    ln -s "$out/lib/signal-desktop/signal-desktop" $out/bin/${meta.mainProgram}
-
-    # Create required symlinks:
-    ln -s libGLESv2.so "$out/lib/signal-desktop/libGLESv2.so.2"
-
-    # Compress the emoji sheets to webp, as signal expects webp images. The flags used are the same as those used upstream.
-    cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-32} -o asar-contents/images/emoji-sheet-32.webp
-    cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-64} -o asar-contents/images/emoji-sheet-64.webp
+  installPhase =
+    ''
+      runHook preInstall
 
-  '' + lib.optionalString (!withUnfree) ''
-    # Copy the Noto Color Emoji PNGs into the ASAR contents. See `src`
-    # for the motivation, and the script for the technical details.
-    emojiPrefix=$(
-      python3 ${./copy-noto-emoji.py} \
-      ${noto-fonts-color-emoji-png}/share/noto-fonts-color-emoji-png \
-      asar-contents
-    )
+      mkdir -p $out/lib
+
+      mv usr/share $out/share
+      mv "${libdir}" "$out/lib/signal-desktop"
+
+      # Symlink to bin
+      mkdir -p $out/bin
+      ln -s "$out/lib/signal-desktop/signal-desktop" $out/bin/${meta.mainProgram}
+
+      # Create required symlinks:
+      ln -s libGLESv2.so "$out/lib/signal-desktop/libGLESv2.so.2"
+
+      # Compress the emoji sheets to webp, as signal expects webp images. The flags used are the same as those used upstream.
+      cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-32} -o asar-contents/images/emoji-sheet-32.webp
+      cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-64} -o asar-contents/images/emoji-sheet-64.webp
+
+    ''
+    + lib.optionalString (!withUnfree) ''
+      # Copy the Noto Color Emoji PNGs into the ASAR contents. See `src`
+      # for the motivation, and the script for the technical details.
+      emojiPrefix=$(
+        python3 ${./copy-noto-emoji.py} \
+        ${noto-fonts-color-emoji-png}/share/noto-fonts-color-emoji-png \
+        asar-contents
+      )
+
+      # Replace the URL used for fetching large versions of emoji with
+      # the local path to our copied PNGs.
+      substituteInPlace asar-contents/preload.bundle.js \
+        --replace-fail \
+          'emoji://jumbo?emoji=' \
+          "file://$out/lib/signal-desktop/resources/app.asar/$emojiPrefix/"
+
+      # `asar(1)` copies files from the corresponding `.unpacked`
+      # directory when extracting, and will put them back in the modified
+      # archive if you don’t specify them again when repacking. Signal
+      # leaves their native `.node` libraries unpacked, so we match that.
+      asar pack \
+        --unpack '*.node' \
+        asar-contents \
+        "$out/lib/signal-desktop/resources/app.asar"
+    ''
+    + ''
 
-    # Replace the URL used for fetching large versions of emoji with
-    # the local path to our copied PNGs.
-    substituteInPlace asar-contents/preload.bundle.js \
-      --replace-fail \
-        'emoji://jumbo?emoji=' \
-        "file://$out/lib/signal-desktop/resources/app.asar/$emojiPrefix/"
-
-    # `asar(1)` copies files from the corresponding `.unpacked`
-    # directory when extracting, and will put them back in the modified
-    # archive if you don’t specify them again when repacking. Signal
-    # leaves their native `.node` libraries unpacked, so we match that.
-    asar pack \
-      --unpack '*.node' \
-      asar-contents \
-      "$out/lib/signal-desktop/resources/app.asar"
-  '' + ''
-
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   preFixup = ''
     gappsWrapperArgs+=(
