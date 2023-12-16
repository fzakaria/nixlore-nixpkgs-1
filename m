From: "Matt Schreiber" <tomeon@dogea.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/top-level: pass activation scripts as files
Date: Sat, 16 Dec 2023 17:05:18 +0000
Message-ID: <274765.patch.0979be51a619@nixpkgs.nixlore.dev>
In-Reply-To: <274765@nixpkgs.nixlore.dev>
References: <274765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274765/commits/0979be51a619d625bcd254728467483fff6aa0b1
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to stop Bash from complaining "Argument list too long" due to very large
activation scripts.
---
 nixos/modules/system/activation/activatable-system.nix | 8 ++++++--
 nixos/modules/system/activation/top-level.nix          | 6 +++++-
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
index bb207ec0c18f..1593f54ca814 100644
--- a/nixos/modules/system/activation/activatable-system.nix
+++ b/nixos/modules/system/activation/activatable-system.nix
@@ -13,6 +13,10 @@ let
     ;
 
   systemBuilderArgs = {
+    passAsFile = [
+      "activationScript"
+      "dryActivationScript"
+    ];
     activationScript = config.system.activationScripts.script;
     dryActivationScript = config.system.dryActivationScript;
   };
@@ -54,8 +58,8 @@ in
   };
   config = {
     system.activatableSystemBuilderCommands = ''
-      echo "$activationScript" > $out/activate
-      echo "$dryActivationScript" > $out/dry-activate
+      mv "$activationScriptPath" $out/activate
+      mv "$dryActivationScriptPath" $out/dry-activate
       substituteInPlace $out/activate --subst-var-by out ''${!toplevelVar}
       substituteInPlace $out/dry-activate --subst-var-by out ''${!toplevelVar}
       chmod u+x $out/activate $out/dry-activate
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 56e97d3fdea9..8cab25d9d1e4 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -64,7 +64,6 @@ let
       name = "nixos-system-${config.system.name}-${config.system.nixos.label}";
       preferLocalBuild = true;
       allowSubstitutes = false;
-      passAsFile = [ "extraDependencies" ];
       buildCommand = systemBuilder;
 
       systemd = config.systemd.package;
@@ -386,6 +385,11 @@ in
         # to the system closure, which defeats the purpose of the `system.checks`
         # option, as opposed to `system.extraDependencies`.
         passedChecks = concatStringsSep " " config.system.checks;
+
+        # Define `passAsFile` here, rather than in the body of `baseSystem`, so
+        # that it can be augmented with "activationScript" and
+        # "dryActivationScript" in `./activatable-system.nix`.
+        passAsFile = [ "extraDependencies" ];
       }
       // lib.optionalAttrs (config.system.forbiddenDependenciesRegexes != [ ]) {
         closureInfo = pkgs.closureInfo {
