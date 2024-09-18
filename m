From: "Thomas BESSOU" <thomas.bessou@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireplumber: Add alsaDisableSuspension option
Date: Wed, 18 Sep 2024 13:08:41 +0000
Message-ID: <342793.patch.731a0e04f158@nixpkgs.nixlore.dev>
In-Reply-To: <342793@nixpkgs.nixlore.dev>
References: <342793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342793/commits/731a0e04f15862b912a8b70157740452533868d9
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful in scenarios described in the option description (beeping/cracking/popping sounds when not playing or starting playback)

It did take me a bit of time to figure out the appropriate syntax to get this working on my own configuration via extraConfig, and it ended up being somewhat verbose, so I did find myself regretting that this wasn't simply an option made available as part of the module.
---
 .../desktops/pipewire/wireplumber.nix         | 39 ++++++++++++++++++-
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
index cccb892cecf7..f338ece96fd9 100644
--- a/nixos/modules/services/desktops/pipewire/wireplumber.nix
+++ b/nixos/modules/services/desktops/pipewire/wireplumber.nix
@@ -4,7 +4,7 @@ let
   inherit (builtins) concatMap;
   inherit (lib) maintainers;
   inherit (lib.attrsets) attrByPath mapAttrsToList;
-  inherit (lib.lists) flatten optional;
+  inherit (lib.lists) flatten optional optionals;
   inherit (lib.modules) mkIf;
   inherit (lib.options) literalExpression mkOption;
   inherit (lib.strings) concatStringsSep makeSearchPath;
@@ -200,6 +200,26 @@ in
           [wiki-filter-chain]: https://docs.pipewire.org/page_module_filter_chain.html
         '';
       };
+
+      alsaDisableSuspension = mkOption {
+        type = bool;
+        default = false;
+        description = ''
+          Disable the suspension of ALSA devices when they are not in use.
+
+          On some setups, one may get audio delay or audible pop/crack when starting playback,
+          or noise when no audio is playing.
+          This is caused by node suspension when inactive.
+          Disabling suspension can solve these issues.
+
+          Note that this only disables suspension for ALSA devices, not for Bluetooth devices.
+
+          See also:
+          - [Arch wiki PipeWire page - node suspension section][arch-wiki-pipewire-node-suspension]
+
+          [arch-wiki-pipewire-node-suspension]: https://wiki.archlinux.org/title/PipeWire#Noticeable_audio_delay_or_audible_pop/crack_when_starting_playback
+        '';
+      };
     };
   };
 
@@ -215,6 +235,20 @@ in
         }
       '';
 
+      alsaDisableSuspensionConfigPkg = mapConfigToFiles {
+        "51-disable-suspension" = {
+          "monitor.alsa.rules" = [
+            {
+              matches = [
+                { "node.name" = "~alsa_input.*"; } # Matches all sources
+                { "node.name" = "~alsa_output.*"; } # Matches all sinks
+              ];
+              actions.update-props."session.suspend-timeout-seconds" = 0;
+            }
+          ];
+        };
+      };
+
       extraConfigPkg = pkgs.buildEnv {
         name = "wireplumber-extra-config";
         paths = mapConfigToFiles cfg.extraConfig;
@@ -229,7 +263,8 @@ in
 
       configPackages = cfg.configPackages
         ++ [ extraConfigPkg extraScriptsPkg ]
-        ++ optional (!pwUsedForAudio) pwNotForAudioConfigPkg;
+        ++ optional (!pwUsedForAudio) pwNotForAudioConfigPkg
+        ++ optionals cfg.alsaDisableSuspension alsaDisableSuspensionConfigPkg;
 
       configs = pkgs.buildEnv {
         name = "wireplumber-configs";
