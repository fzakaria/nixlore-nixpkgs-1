From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 26 Aug 2025 19:36:16 +0000
Message-ID: <306767.c3225490181@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-3225490181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More changes
- Elaborate on the comment above the patch for the desktop file.
- Make `installPhase` more consistently written. Also put the PNG icon in 256x256 and not in scalable.
- Fix error in `meta.longDescription` that referred to the previous `pd` attribute.
- Rewrite `meta.longDescription` to be more concise.
- Since `unfree` was commented out, remove the comment from `meta.license`

@SigmaSquadron 

``` diff
diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index 0c5fc63652de..875980016495 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -54,7 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "git rev-parse --abbrev-ref HEAD" \
                        "echo port"
     ''
-    # Point toward the compiled binary and not the shell wrapper.
+    # Point toward the compiled binary and not the shell wrapper since
+    # the rom auto-detection logic is not needed in this build.
     + ''
       substituteInPlace dist/linux/io.github.fgsfdsfgs.perfect_dark.desktop \
         --replace-fail "Exec=io.github.fgsfdsfgs.perfect_dark.sh" \
@@ -77,17 +78,17 @@ stdenv.mkDerivation (finalAttrs: {

   installPhase = ''
     runHook preInstall
-    pushd ..

+    pushd ..
     install -Dm755 build/pd.* $out/bin/io.github.fgsfdsfgs.perfect_dark
     install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.desktop \
-            -t $out/share/applications/
+            -t $out/share/applications
     install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.png \
-            -t $out/share/icons/hicolor/scalable/apps/
+            -t $out/share/icons/hicolor/256x256/apps
     install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.metainfo.xml \
-            -t $out/share/metainfo/
-
+            -t $out/share/metainfo
     popd
+
     runHook postInstall
   '';

@@ -98,18 +99,16 @@ stdenv.mkDerivation (finalAttrs: {
       shooter Perfect Dark to modern systems.

       You'll need to provide a copy of the ROM at
-      `$HOME/.local/share/perfectdark/data/pd.${romID}.z64`
-      to launch the game.
-
-      You can also change the ROM variant of this game with an
-      expression like this:
+      `$HOME/.local/share/perfectdark/data/pd.${romID}.z64` to launch
+      the game.

-      `pd.override { romID = "jpn-final" }`
+      Though `ntsc-final` is the recommended default, you can change
+      the ROM variant of this game via an override like so:

-      Supported romIDs are `${lib.generators.toPretty { } roms}`.
+      `perfect_dark.override { romID = "jpn-final"; }`

-      `ntsc-final` the default as it is the only recommended one by
-      upstream.
+      Supported `romID` values are are `${lib.generators.toPretty { }
+      roms}`.
     '';
     homepage = "https://github.com/fgsfdsfgs/perfect_dark/";
     license = with lib.licenses; [
@@ -117,10 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       # tools/mkrom/gzip
       gpl3Plus
-      # The project's original work is licensed under MIT, but a lot of
-      # it can be seen as a derivative work of an unfree piece of
-      # software. We account for that here.
-      # unfree
     ];
     maintainers = with lib.maintainers; [
       PaulGrandperrin

```
