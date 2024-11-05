From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] factorio: nixfmt
Date: Tue, 05 Nov 2024 11:26:30 +0000
Message-ID: <353803.patch.60ace15cac50@nixpkgs.nixlore.dev>
In-Reply-To: <353803@nixpkgs.nixlore.dev>
References: <353803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353803/commits/60ace15cac50458e34874d386f37933214978cd7
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a819d416fec5fca0675a46b0669b983dc282770)
---
 pkgs/by-name/fa/factorio/package.nix | 266 +++++++++++++++------------
 1 file changed, 147 insertions(+), 119 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 01216cf70f6b..dd28a761d4cf 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -1,33 +1,35 @@
-{ lib
-, alsa-lib
-, factorio-utils
-, fetchurl
-, libGL
-, libICE
-, libSM
-, libX11
-, libXcursor
-, libXext
-, libXi
-, libXinerama
-, libXrandr
-, libpulseaudio
-, libxkbcommon
-, makeDesktopItem
-, makeWrapper
-, releaseType
-, stdenv
-, wayland
-
-, mods-dat ? null
-, versionsJson ? ./versions.json
-, username ? ""
-, token ? "" # get/reset token at https://factorio.com/profile
-, experimental ? false # true means to always use the latest branch
-, ...
-} @ args:
-
-assert releaseType == "alpha"
+{
+  lib,
+  alsa-lib,
+  factorio-utils,
+  fetchurl,
+  libGL,
+  libICE,
+  libSM,
+  libX11,
+  libXcursor,
+  libXext,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libpulseaudio,
+  libxkbcommon,
+  makeDesktopItem,
+  makeWrapper,
+  releaseType,
+  stdenv,
+  wayland,
+
+  mods-dat ? null,
+  versionsJson ? ./versions.json,
+  username ? "",
+  token ? "", # get/reset token at https://factorio.com/profile
+  experimental ? false, # true means to always use the latest branch
+  ...
+}@args:
+
+assert
+  releaseType == "alpha"
   || releaseType == "headless"
   || releaseType == "demo"
   || releaseType == "expansion";
@@ -86,55 +88,69 @@ let
   versions = importJSON versionsJson;
   binDists = makeBinDists versions;
 
-  actual = binDists.${stdenv.hostPlatform.system}.${releaseType}.${branch} or (throw "Factorio ${releaseType}-${branch} binaries for ${stdenv.hostPlatform.system} are not available for download.");
+  actual =
+    binDists.${stdenv.hostPlatform.system}.${releaseType}.${branch}
+      or (throw "Factorio ${releaseType}-${branch} binaries for ${stdenv.hostPlatform.system} are not available for download.");
 
-  makeBinDists = versions:
+  makeBinDists =
+    versions:
     let
-      f = path: name: value:
+      f =
+        path: name: value:
         if builtins.isAttrs value then
-          if value ? "name" then
-            makeBinDist value
-          else
-            builtins.mapAttrs (f (path ++ [ name ])) value
+          if value ? "name" then makeBinDist value else builtins.mapAttrs (f (path ++ [ name ])) value
         else
           throw "expected attrset at ${toString path} - got ${toString value}";
     in
     builtins.mapAttrs (f [ ]) versions;
-  makeBinDist = { name, version, tarDirectory, url, sha256, needsAuth }: {
-    inherit version tarDirectory;
-    src =
-      if !needsAuth then
-        fetchurl { inherit name url sha256; }
-      else
-        (lib.overrideDerivation
-          (fetchurl {
-            inherit name url sha256;
-            curlOptsList = [
-              "--get"
-              "--data-urlencode"
-              "username@username"
-              "--data-urlencode"
-              "token@token"
-            ];
-          })
-          (_: {
-            # This preHook hides the credentials from /proc
-            preHook =
-              if username != "" && token != "" then ''
-                echo -n "${username}" >username
-                echo -n "${token}"    >token
-              '' else ''
-                # Deliberately failing since username/token was not provided, so we can't fetch.
-                # We can't use builtins.throw since we want the result to be used if the tar is in the store already.
-                exit 1
+  makeBinDist =
+    {
+      name,
+      version,
+      tarDirectory,
+      url,
+      sha256,
+      needsAuth,
+    }:
+    {
+      inherit version tarDirectory;
+      src =
+        if !needsAuth then
+          fetchurl { inherit name url sha256; }
+        else
+          (lib.overrideDerivation
+            (fetchurl {
+              inherit name url sha256;
+              curlOptsList = [
+                "--get"
+                "--data-urlencode"
+                "username@username"
+                "--data-urlencode"
+                "token@token"
+              ];
+            })
+            (_: {
+              # This preHook hides the credentials from /proc
+              preHook =
+                if username != "" && token != "" then
+                  ''
+                    echo -n "${username}" >username
+                    echo -n "${token}"    >token
+                  ''
+                else
+                  ''
+                    # Deliberately failing since username/token was not provided, so we can't fetch.
+                    # We can't use builtins.throw since we want the result to be used if the tar is in the store already.
+                    exit 1
+                  '';
+              failureHook = ''
+                cat <<EOF
+                ${helpMsg}
+                EOF
               '';
-            failureHook = ''
-              cat <<EOF
-              ${helpMsg}
-              EOF
-            '';
-          }));
-  };
+            })
+          );
+    };
 
   configBaseCfg = ''
     use-system-read-write-data-directories=false
@@ -175,11 +191,14 @@ let
     '';
 
     passthru.updateScript =
-      if (username != "" && token != "") then [
-        ./update.py
-        "--username=${username}"
-        "--token=${token}"
-      ] else null;
+      if (username != "" && token != "") then
+        [
+          ./update.py
+          "--username=${username}"
+          "--token=${token}"
+        ]
+      else
+        null;
 
     meta = {
       description = "A game in which you build and maintain factories";
@@ -198,7 +217,12 @@ let
       homepage = "https://www.factorio.com/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.unfree;
-      maintainers = with lib.maintainers; [ Baughn elitak priegger lukegb ];
+      maintainers = with lib.maintainers; [
+        Baughn
+        elitak
+        priegger
+        lukegb
+      ];
       platforms = [ "x86_64-linux" ];
       mainProgram = "factorio";
     };
@@ -227,51 +251,55 @@ let
         wayland
       ];
 
-      installPhase = base.installPhase + ''
-        wrapProgram $out/bin/factorio                                \
-          --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$libPath \
-          --run "$out/share/factorio/update-config.sh"               \
-          --argv0 ""                                                 \
-          --add-flags "-c \$HOME/.factorio/config.cfg"               \
-          ${lib.optionalString (mods!=[]) "--add-flags --mod-directory=${modDir}"}
-
-          # TODO Currently, every time a mod is changed/added/removed using the
-          # modlist, a new derivation will take up the entire footprint of the
-          # client. The only way to avoid this is to remove the mods arg from the
-          # package function. The modsDir derivation will have to be built
-          # separately and have the user specify it in the .factorio config or
-          # right along side it using a symlink into the store I think i will
-          # just remove mods for the client derivation entirely. this is much
-          # cleaner and more useful for headless mode.
-
-          # TODO: trying to toggle off a mod will result in read-only-fs-error.
-          # not much we can do about that except warn the user somewhere. In
-          # fact, no exit will be clean, since this error will happen on close
-          # regardless. just prints an ugly stacktrace but seems to be otherwise
-          # harmless, unless maybe the user forgets and tries to use the mod
-          # manager.
-
-        install -m0644 <(cat << EOF
-        ${configBaseCfg}
-        EOF
-        ) $out/share/factorio/config-base.cfg
-
-        install -m0755 <(cat << EOF
-        ${updateConfigSh}
-        EOF
-        ) $out/share/factorio/update-config.sh
-
-        mkdir -p $out/share/icons/hicolor/{64x64,128x128}/apps
-        cp -a data/core/graphics/factorio-icon.png $out/share/icons/hicolor/64x64/apps/factorio.png
-        cp -a data/core/graphics/factorio-icon@2x.png $out/share/icons/hicolor/128x128/apps/factorio.png
-        ln -s ${desktopItem}/share/applications $out/share/
-      '';
+      installPhase =
+        base.installPhase
+        + ''
+          wrapProgram $out/bin/factorio                                \
+            --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$libPath \
+            --run "$out/share/factorio/update-config.sh"               \
+            --argv0 ""                                                 \
+            --add-flags "-c \$HOME/.factorio/config.cfg"               \
+            ${lib.optionalString (mods != [ ]) "--add-flags --mod-directory=${modDir}"}
+
+            # TODO Currently, every time a mod is changed/added/removed using the
+            # modlist, a new derivation will take up the entire footprint of the
+            # client. The only way to avoid this is to remove the mods arg from the
+            # package function. The modsDir derivation will have to be built
+            # separately and have the user specify it in the .factorio config or
+            # right along side it using a symlink into the store I think i will
+            # just remove mods for the client derivation entirely. this is much
+            # cleaner and more useful for headless mode.
+
+            # TODO: trying to toggle off a mod will result in read-only-fs-error.
+            # not much we can do about that except warn the user somewhere. In
+            # fact, no exit will be clean, since this error will happen on close
+            # regardless. just prints an ugly stacktrace but seems to be otherwise
+            # harmless, unless maybe the user forgets and tries to use the mod
+            # manager.
+
+          install -m0644 <(cat << EOF
+          ${configBaseCfg}
+          EOF
+          ) $out/share/factorio/config-base.cfg
+
+          install -m0755 <(cat << EOF
+          ${updateConfigSh}
+          EOF
+          ) $out/share/factorio/update-config.sh
+
+          mkdir -p $out/share/icons/hicolor/{64x64,128x128}/apps
+          cp -a data/core/graphics/factorio-icon.png $out/share/icons/hicolor/64x64/apps/factorio.png
+          cp -a data/core/graphics/factorio-icon@2x.png $out/share/icons/hicolor/128x128/apps/factorio.png
+          ln -s ${desktopItem}/share/applications $out/share/
+        '';
     };
     alpha = demo // {
 
-      installPhase = demo.installPhase + ''
-        cp -a doc-html $out/share/factorio
-      '';
+      installPhase =
+        demo.installPhase
+        + ''
+          cp -a doc-html $out/share/factorio
+        '';
     };
     expansion = alpha;
   };
