From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_mpvScripts:_mpv_=E2=86=92_builtins?=
Date: Thu, 28 Nov 2024 15:19:37 +0000
Message-ID: <359866.patch.e7535d9bc9b0@nixpkgs.nixlore.dev>
In-Reply-To: <359866@nixpkgs.nixlore.dev>
References: <359866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359866/commits/e7535d9bc9b06377cfb61ba937246a7c5c3a3884
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts.nix       |  2 +-
 .../video/mpv/scripts/builtins.nix            | 44 +++++++++++++++++++
 pkgs/applications/video/mpv/scripts/mpv.nix   | 44 -------------------
 3 files changed, 45 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/applications/video/mpv/scripts/builtins.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv.nix

diff --git a/pkgs/applications/video/mpv/scripts.nix b/pkgs/applications/video/mpv/scripts.nix
index 06df10beecd5..151674c8a958 100644
--- a/pkgs/applications/video/mpv/scripts.nix
+++ b/pkgs/applications/video/mpv/scripts.nix
@@ -95,7 +95,7 @@ let
       ];
 
   mkAliases = self: {
-    inherit (self.mpv)
+    inherit (self.builtins)
       acompressor
       autocrop
       autodeint
diff --git a/pkgs/applications/video/mpv/scripts/builtins.nix b/pkgs/applications/video/mpv/scripts/builtins.nix
new file mode 100644
index 000000000000..5e0af3403fb2
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/builtins.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildLua,
+  mpv-unwrapped,
+}:
+
+let
+  mkBuiltin =
+    name: args:
+    let
+      srcPath = "TOOLS/lua/${name}.lua";
+    in
+    buildLua (
+      lib.attrsets.recursiveUpdate rec {
+        inherit (mpv-unwrapped) src version;
+        pname = "mpv-${name}";
+
+        dontUnpack = true;
+        scriptPath = "${src}/${srcPath}";
+
+        meta = with lib; {
+          inherit (mpv-unwrapped.meta) license;
+          homepage = "https://github.com/mpv-player/mpv/blob/v${version}/${srcPath}";
+        };
+      } args
+    );
+in
+lib.recurseIntoAttrs (
+  lib.mapAttrs (name: lib.makeOverridable (mkBuiltin name)) {
+    acompressor.meta = {
+      description = "Script to toggle and control ffmpeg's dynamic range compression filter";
+      maintainers = with lib.maintainers; [ nicoo ];
+    };
+
+    autocrop.meta.description = "This script uses the lavfi cropdetect filter to automatically insert a crop filter with appropriate parameters for the currently playing video";
+
+    autodeint.meta.description = "This script uses the lavfi idet filter to automatically insert the appropriate deinterlacing filter based on a short section of the currently playing video";
+
+    autoload.meta = {
+      description = "This script automatically loads playlist entries before and after the currently played file";
+      maintainers = [ lib.maintainers.dawidsowa ];
+    };
+  }
+)
diff --git a/pkgs/applications/video/mpv/scripts/mpv.nix b/pkgs/applications/video/mpv/scripts/mpv.nix
deleted file mode 100644
index 5e0af3403fb2..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildLua,
-  mpv-unwrapped,
-}:
-
-let
-  mkBuiltin =
-    name: args:
-    let
-      srcPath = "TOOLS/lua/${name}.lua";
-    in
-    buildLua (
-      lib.attrsets.recursiveUpdate rec {
-        inherit (mpv-unwrapped) src version;
-        pname = "mpv-${name}";
-
-        dontUnpack = true;
-        scriptPath = "${src}/${srcPath}";
-
-        meta = with lib; {
-          inherit (mpv-unwrapped.meta) license;
-          homepage = "https://github.com/mpv-player/mpv/blob/v${version}/${srcPath}";
-        };
-      } args
-    );
-in
-lib.recurseIntoAttrs (
-  lib.mapAttrs (name: lib.makeOverridable (mkBuiltin name)) {
-    acompressor.meta = {
-      description = "Script to toggle and control ffmpeg's dynamic range compression filter";
-      maintainers = with lib.maintainers; [ nicoo ];
-    };
-
-    autocrop.meta.description = "This script uses the lavfi cropdetect filter to automatically insert a crop filter with appropriate parameters for the currently playing video";
-
-    autodeint.meta.description = "This script uses the lavfi idet filter to automatically insert the appropriate deinterlacing filter based on a short section of the currently playing video";
-
-    autoload.meta = {
-      description = "This script automatically loads playlist entries before and after the currently played file";
-      maintainers = [ lib.maintainers.dawidsowa ];
-    };
-  }
-)
