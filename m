From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpv.scripts: convert scope to packagesFromDirectoryRecursive
Date: Thu, 28 Nov 2024 00:56:20 +0000
Message-ID: <359714.patch.e77dbf381d9a@nixpkgs.nixlore.dev>
In-Reply-To: <359714@nixpkgs.nixlore.dev>
References: <359714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359714/commits/e77dbf381d9a2931c090842453c5c5ae9fb012dd
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will make maintainence easier by reducing merge conflicts when
adding/removing packages (no more `callPackage` list).
---
 pkgs/applications/video/mpv/default.nix       |   2 +-
 pkgs/applications/video/mpv/scripts.nix       | 114 +++++++++++++
 .../video/mpv/scripts/default.nix             | 159 ------------------
 pkgs/applications/video/mpv/scripts/mpv.nix   |  26 +--
 .../video/mpv/scripts/occivink.nix            |  34 ++--
 5 files changed, 147 insertions(+), 188 deletions(-)
 create mode 100644 pkgs/applications/video/mpv/scripts.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/default.nix

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 30a3fa8be994..e66f19778605 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -282,7 +282,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
 
     wrapper = callPackage ./wrapper.nix { };
-    scripts = callPackage ./scripts { };
+    scripts = callPackage ./scripts.nix { };
 
     tests = {
       inherit (nixosTests) mpv;
diff --git a/pkgs/applications/video/mpv/scripts.nix b/pkgs/applications/video/mpv/scripts.nix
new file mode 100644
index 000000000000..11feba9c6bfd
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  config,
+  newScope,
+  runCommand,
+}:
+
+let
+  unionOfDisjoints = lib.fold lib.attrsets.unionOfDisjoint { };
+
+  addTests =
+    attrPath: drv:
+    if !lib.isDerivation drv then
+      drv
+    else
+      let
+        name = lib.concatStringsSep "." attrPath;
+
+        inherit (drv) scriptName;
+        scriptPath = "share/mpv/scripts/${scriptName}";
+        fullScriptPath = "${drv}/${scriptPath}";
+      in
+      drv.overrideAttrs (old: {
+        passthru = (old.passthru or { }) // {
+          tests = unionOfDisjoints [
+            (old.passthru.tests or { })
+
+            {
+              scriptName-is-valid =
+                runCommand "mpvScripts.${name}.passthru.tests.scriptName-is-valid"
+                  {
+                    meta.maintainers = with lib.maintainers; [ nicoo ];
+                    preferLocalBuild = true;
+                  }
+                  ''
+                    if [ -e "${fullScriptPath}" ]; then
+                      touch $out
+                    else
+                      echo "mpvScripts.${name} does not contain a script named \"${scriptName}\"" >&2
+                      exit 1
+                    fi
+                  '';
+            }
+
+            # can't check whether `fullScriptPath` is a directory, in pure-evaluation mode
+            (lib.optionalAttrs
+              (
+                !lib.any (s: lib.hasSuffix s drv.passthru.scriptName) [
+                  ".js"
+                  ".lua"
+                  ".so"
+                ]
+              )
+              {
+                single-main-in-script-dir =
+                  runCommand "mpvScripts.${name}.passthru.tests.single-main-in-script-dir"
+                    {
+                      meta.maintainers = with lib.maintainers; [ nicoo ];
+                      preferLocalBuild = true;
+                    }
+                    ''
+                      die() {
+                        echo "$@" >&2
+                        exit 1
+                      }
+
+                      cd "${drv}/${scriptPath}"  # so the glob expands to filenames only
+                      mains=( main.* )
+                      if [ "''${#mains[*]}" -eq 1 ]; then
+                        touch $out
+                      elif [ "''${#mains[*]}" -eq 0 ]; then
+                        die "'${scriptPath}' contains no 'main.*' file"
+                      else
+                        die "'${scriptPath}' contains multiple 'main.*' files:" "''${mains[*]}"
+                      fi
+                    '';
+              }
+            )
+          ];
+        };
+      });
+
+  scope =
+    self:
+    lib.mapAttrsRecursiveCond (x: x.recurseForDerivations or false) addTests (
+      lib.recurseIntoAttrs (
+        lib.filesystem.packagesFromDirectoryRecursive {
+          inherit (self) callPackage;
+          directory = ./scripts;
+        }
+      )
+    );
+
+  aliases = self: {
+    acompressor = self.mpv.acompressor; # added 2024-11-28
+    autocrop = self.mpv.autocrop; # added 2024-11-28
+    autodeint = self.mpv.autodeint; # added 2024-11-28
+    autoload = self.mpv.autoload; # added 2024-11-28
+    blacklistExtensions = self.occivink.blacklistExtensions; # added 2024-11-28
+    crop = self.occivink.crop; # added 2024-11-28
+    encode = self.occivink.encode; # added 2024-11-28
+    seekTo = self.occivink.seekTo; # added 2024-11-28
+    youtube-quality = throw "'youtube-quality' is no longer maintained, use 'quality-menu' instead"; # added 2023-07-14
+  };
+in
+
+lib.pipe scope [
+  (lib.makeScope newScope)
+  (
+    self:
+    assert builtins.intersectAttrs self (aliases self) == { };
+    self // lib.optionalAttrs config.allowAliases (aliases self)
+  )
+]
diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
deleted file mode 100644
index 5e3d3aa4e3ab..000000000000
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{
-  lib,
-  config,
-  newScope,
-  runCommand,
-}:
-
-let
-  unionOfDisjoints = lib.fold lib.attrsets.unionOfDisjoint { };
-
-  addTests =
-    attrPath: drv:
-    if !lib.isDerivation drv then
-      drv
-    else
-      let
-        name = lib.concatStringsSep "." attrPath;
-
-        inherit (drv) scriptName;
-        scriptPath = "share/mpv/scripts/${scriptName}";
-        fullScriptPath = "${drv}/${scriptPath}";
-      in
-      drv.overrideAttrs (old: {
-        passthru = (old.passthru or { }) // {
-          tests = unionOfDisjoints [
-            (old.passthru.tests or { })
-
-            {
-              scriptName-is-valid =
-                runCommand "mpvScripts.${name}.passthru.tests.scriptName-is-valid"
-                  {
-                    meta.maintainers = with lib.maintainers; [ nicoo ];
-                    preferLocalBuild = true;
-                  }
-                  ''
-                    if [ -e "${fullScriptPath}" ]; then
-                      touch $out
-                    else
-                      echo "mpvScripts.${name} does not contain a script named \"${scriptName}\"" >&2
-                      exit 1
-                    fi
-                  '';
-            }
-
-            # can't check whether `fullScriptPath` is a directory, in pure-evaluation mode
-            (lib.optionalAttrs
-              (
-                !lib.any (s: lib.hasSuffix s drv.passthru.scriptName) [
-                  ".js"
-                  ".lua"
-                  ".so"
-                ]
-              )
-              {
-                single-main-in-script-dir =
-                  runCommand "mpvScripts.${name}.passthru.tests.single-main-in-script-dir"
-                    {
-                      meta.maintainers = with lib.maintainers; [ nicoo ];
-                      preferLocalBuild = true;
-                    }
-                    ''
-                      die() {
-                        echo "$@" >&2
-                        exit 1
-                      }
-
-                      cd "${drv}/${scriptPath}"  # so the glob expands to filenames only
-                      mains=( main.* )
-                      if [ "''${#mains[*]}" -eq 1 ]; then
-                        touch $out
-                      elif [ "''${#mains[*]}" -eq 0 ]; then
-                        die "'${scriptPath}' contains no 'main.*' file"
-                      else
-                        die "'${scriptPath}' contains multiple 'main.*' files:" "''${mains[*]}"
-                      fi
-                    '';
-              }
-            )
-          ];
-        };
-      });
-
-  scope =
-    self:
-    let
-      inherit (self) callPackage;
-    in
-    lib.mapAttrsRecursiveCond (x: x.recurseForDerivations or false) addTests (
-      lib.recurseIntoAttrs {
-        inherit (callPackage ./mpv.nix { })
-          acompressor
-          autocrop
-          autodeint
-          autoload
-          ;
-        inherit (callPackage ./occivink.nix { })
-          blacklistExtensions
-          crop
-          encode
-          seekTo
-          ;
-
-        buildLua = callPackage ./buildLua.nix { };
-        autosub = callPackage ./autosub.nix { };
-        autosubsync-mpv = callPackage ./autosubsync-mpv.nix { };
-        chapterskip = callPackage ./chapterskip.nix { };
-        convert = callPackage ./convert.nix { };
-        cutter = callPackage ./cutter.nix { };
-        dynamic-crop = callPackage ./dynamic-crop.nix { };
-        evafast = callPackage ./evafast.nix { };
-        inhibit-gnome = callPackage ./inhibit-gnome.nix { };
-        memo = callPackage ./memo.nix { };
-        manga-reader = callPackage ./manga-reader.nix { };
-        modernx = callPackage ./modernx.nix { };
-        modernx-zydezu = callPackage ./modernx-zydezu.nix { };
-        mpris = callPackage ./mpris.nix { };
-        mpv-cheatsheet = callPackage ./mpv-cheatsheet.nix { };
-        mpv-discord = callPackage ./mpv-discord.nix { };
-        mpv-notify-send = callPackage ./mpv-notify-send.nix { };
-        mpv-osc-modern = callPackage ./mpv-osc-modern.nix { };
-        mpv-osc-tethys = callPackage ./mpv-osc-tethys.nix { };
-        mpv-playlistmanager = callPackage ./mpv-playlistmanager.nix { };
-        mpv-slicing = callPackage ./mpv-slicing.nix { };
-        mpv-subtitle-lines = callPackage ./mpv-subtitle-lines.nix { };
-        mpv-webm = callPackage ./mpv-webm.nix { };
-        mpvacious = callPackage ./mpvacious.nix { };
-        quack = callPackage ./quack.nix { };
-        quality-menu = callPackage ./quality-menu.nix { };
-        reload = callPackage ./reload.nix { };
-        simple-mpv-webui = callPackage ./simple-mpv-webui.nix { };
-        smart-copy-paste-2 = callPackage ./smart-copy-paste-2.nix { };
-        smartskip = callPackage ./smartskip.nix { };
-        sponsorblock = callPackage ./sponsorblock.nix { };
-        sponsorblock-minimal = callPackage ./sponsorblock-minimal.nix { };
-        thumbfast = callPackage ./thumbfast.nix { };
-        thumbnail = callPackage ./thumbnail.nix { };
-        uosc = callPackage ./uosc.nix { };
-        videoclip = callPackage ./videoclip.nix { };
-        visualizer = callPackage ./visualizer.nix { };
-        vr-reversal = callPackage ./vr-reversal.nix { };
-        webtorrent-mpv-hook = callPackage ./webtorrent-mpv-hook.nix { };
-        youtube-chat = callPackage ./youtube-chat.nix { };
-        youtube-upnext = callPackage ./youtube-upnext.nix { };
-      }
-    );
-
-  aliases = {
-    youtube-quality = throw "'youtube-quality' is no longer maintained, use 'quality-menu' instead"; # added 2023-07-14
-  };
-in
-
-lib.pipe scope [
-  (lib.makeScope newScope)
-  (
-    self:
-    assert builtins.intersectAttrs self aliases == { };
-    self // lib.optionalAttrs config.allowAliases aliases
-  )
-]
diff --git a/pkgs/applications/video/mpv/scripts/mpv.nix b/pkgs/applications/video/mpv/scripts/mpv.nix
index a81ac77686d5..5e0af3403fb2 100644
--- a/pkgs/applications/video/mpv/scripts/mpv.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv.nix
@@ -25,18 +25,20 @@ let
       } args
     );
 in
-lib.mapAttrs (name: lib.makeOverridable (mkBuiltin name)) {
-  acompressor.meta = {
-    description = "Script to toggle and control ffmpeg's dynamic range compression filter";
-    maintainers = with lib.maintainers; [ nicoo ];
-  };
+lib.recurseIntoAttrs (
+  lib.mapAttrs (name: lib.makeOverridable (mkBuiltin name)) {
+    acompressor.meta = {
+      description = "Script to toggle and control ffmpeg's dynamic range compression filter";
+      maintainers = with lib.maintainers; [ nicoo ];
+    };
 
-  autocrop.meta.description = "This script uses the lavfi cropdetect filter to automatically insert a crop filter with appropriate parameters for the currently playing video";
+    autocrop.meta.description = "This script uses the lavfi cropdetect filter to automatically insert a crop filter with appropriate parameters for the currently playing video";
 
-  autodeint.meta.description = "This script uses the lavfi idet filter to automatically insert the appropriate deinterlacing filter based on a short section of the currently playing video";
+    autodeint.meta.description = "This script uses the lavfi idet filter to automatically insert the appropriate deinterlacing filter based on a short section of the currently playing video";
 
-  autoload.meta = {
-    description = "This script automatically loads playlist entries before and after the currently played file";
-    maintainers = [ lib.maintainers.dawidsowa ];
-  };
-}
+    autoload.meta = {
+      description = "This script automatically loads playlist entries before and after the currently played file";
+      maintainers = [ lib.maintainers.dawidsowa ];
+    };
+  }
+)
diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
index f9fe912a612f..cadb4933e9b5 100644
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ b/pkgs/applications/video/mpv/scripts/occivink.nix
@@ -42,19 +42,21 @@ let
     in
     buildLua (lib.attrsets.recursiveUpdate self args);
 in
-lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
-
-  # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
-  crop.meta.description = "Crop the current video in a visual manner";
-  seekTo.meta.description = "Mpv script for seeking to a specific position";
-  blacklistExtensions.meta.description = "Automatically remove playlist entries based on their extension";
-
-  encode = {
-    meta.description = "Make an extract of the video currently playing using ffmpeg";
-
-    postPatch = ''
-      substituteInPlace scripts/encode.lua \
-          --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg}"'
-    '';
-  };
-}
+lib.recurseIntoAttrs (
+  lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
+
+    # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
+    crop.meta.description = "Crop the current video in a visual manner";
+    seekTo.meta.description = "Mpv script for seeking to a specific position";
+    blacklistExtensions.meta.description = "Automatically remove playlist entries based on their extension";
+
+    encode = {
+      meta.description = "Make an extract of the video currently playing using ffmpeg";
+
+      postPatch = ''
+        substituteInPlace scripts/encode.lua \
+            --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg}"'
+      '';
+    };
+  }
+)
