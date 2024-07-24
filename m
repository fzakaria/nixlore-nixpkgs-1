From: "command_block" <mtf@ik.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Wed, 24 Jul 2024 07:12:05 +0000
Message-ID: <329591.patch.ee11ebc75274@nixpkgs.nixlore.dev>
In-Reply-To: <329591@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591/commits/ee11ebc75274f68e7cf65d97a275aadd304c6e1b
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/wrapper.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
index 62ae03ec9ef9..6b930fcfd279 100644
--- a/pkgs/shells/fish/wrapper.nix
+++ b/pkgs/shells/fish/wrapper.nix
@@ -1,4 +1,6 @@
-{ lib, writeShellApplication, fish, writeTextFile }:
+{ lib, symlinkJoin, makeWrapper, writeTextFile }:
+
+fish:
 
 lib.makeOverridable ({
   completionDirs ? [],
@@ -38,15 +40,21 @@ let
     ++ (map (vendorDir "conf") pluginPkgs)
     ++ (map (vendorDir "conf") [ localFishConfig shellAliasesFishConfig ]);
 
-in writeShellApplication {
-  inherit runtimeInputs;
+in symlinkJoin {
   name = "fish";
-  text = ''
-    ${fish}/bin/fish --init-command "
-      set --prepend fish_complete_path ${lib.escapeShellArgs complPath}
-      set --prepend fish_function_path ${lib.escapeShellArgs funcPath}
-      set --local fish_conf_source_path ${lib.escapeShellArgs confPath}
-      for c in \$fish_conf_source_path/*; source \$c; end
-    " "$@"
+  paths = [ fish ];
+  nativeBuildInputs = [ makeWrapper ];
+  postBuild = ''
+    wrapProgram $out/bin/fish \
+      --prefix PATH : ${lib.makeBinPath runtimeInputs} \
+      --add-flags ${lib.escapeShellArg ''
+        --init-command ${lib.escapeShellArg ''
+          set --prepend fish_complete_path ${lib.escapeShellArgs complPath}
+          set --prepend fish_function_path ${lib.escapeShellArgs funcPath}
+          set --local fish_conf_source_path ${lib.escapeShellArgs confPath}
+          for c in $fish_conf_source_path/*; source $c; end
+        ''}
+      ''}
   '';
+  inherit (fish) meta shellPath;
 })
