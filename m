From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/starship: add transientPrompt option set for starship on fish shells
Date: Mon, 21 Apr 2025 01:08:50 +0000
Message-ID: <400431.patch.d19a91345408@nixpkgs.nixlore.dev>
In-Reply-To: <400431@nixpkgs.nixlore.dev>
References: <400431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400431/commits/d19a913454088168e2f9b3543930ee3fc39b32e6
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `fish`, Starship supports transient prompts with no external dependencies.

This commit adds three options that allows users to edit the function bodies of
`starship_transient_prompt_func` and `starship_transient_rprompt_func` and call
`enable_transience` after the Starship initialisation code is sourced into the
shell.

This avoids the need for downstream NixOS configurations to use the
`programs.fish.promptInit` option with the `lib.mkAfter` function to correctly
enable transience.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/programs/starship.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
index 17a2cf9b8666..044054c5452f 100644
--- a/nixos/modules/programs/starship.nix
+++ b/nixos/modules/programs/starship.nix
@@ -65,6 +65,47 @@ in
         See https://starship.rs/config/#prompt for documentation.
       '';
     };
+
+    transientPrompt =
+      let
+        mkTransientPromptOption =
+          side:
+          lib.mkOption {
+            type =
+              with lib.types;
+              nullOr (str // { description = "Fish shell code concatenated with \"\\n\""; });
+            description =
+              let
+                function = "`starship_transient_${lib.optionalString (side == "right") "r"}prompt_func` function";
+              in
+              ''
+                Fish code composing the body of the ${function}. The output of
+                this code will become the ${side} side of the transient prompt.
+
+                Not setting this option (or setting it to `null`) will prevent
+                the ${function} from being generated. By default, the ${side}
+                prompt is ${if (side == "right") then "empty" else "a bold-green '❯' character"}.
+              '';
+            example = "starship module ${if (side == "right") then "time" else "character"}";
+            default = null;
+          };
+      in
+      {
+        enable = lib.mkEnableOption ''
+          Starship's [transient prompt](https://starship.rs/advanced-config/#transientprompt-and-transientrightprompt-in-fish)
+          feature in `fish` shells. After a command has been entered, Starship
+          replaces the usual prompt with the terminal output of the commands
+          defined in the `programs.starship.transientPrompt.left`
+          and `programs.starship.transientPrompt.right` options.
+
+          This option only works with `fish`, as `bash` requires a
+          [custom configuration](https://starship.rs/advanced-config/#transientprompt-and-transientrightprompt-in-bash)
+          involving [Ble.sh](https://github.com/akinomyoga/ble.sh), which can be
+          enabled with `programs.bash.blesh.enable`, but not configured using NixOS
+        '';
+        left = mkTransientPromptOption "left";
+        right = mkTransientPromptOption "right";
+      };
   };
 
   config = lib.mkIf cfg.enable {
@@ -90,7 +131,18 @@ in
         if not test -f "$HOME/.config/starship.toml";
           set -x STARSHIP_CONFIG ${settingsFile}
         end
+        ${lib.optionalString (!isNull cfg.transientPrompt.left) ''
+          function starship_transient_prompt_func
+            ${cfg.transientPrompt.left}
+          end
+        ''}
+        ${lib.optionalString (!isNull cfg.transientPrompt.right) ''
+          function starship_transient_rprompt_func
+            ${cfg.transientPrompt.right}
+          end
+        ''}
         eval (${cfg.package}/bin/starship init fish)
+        ${lib.optionalString cfg.transientPrompt.enable "enable_transience"}
       end
     '';
 
