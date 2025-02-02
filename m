From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: add extra Args option
Date: Sun, 02 Feb 2025 00:16:24 +0000
Message-ID: <378693.patch.ede014e9a7c7@nixpkgs.nixlore.dev>
In-Reply-To: <378693@nixpkgs.nixlore.dev>
References: <378693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378693/commits/ede014e9a7c75fbbdfb372aa7fd069a2489064c2
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The snapserver module passes the config as cli arguments to the service,
but there was no option to provide cli arguments that are not covered
by other module options, like to increase logging for debugging.

Instead of a debugging option, this is a free text field, to cover
all possible config options that might not be covered by the module

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2505.section.md |  2 ++
 nixos/modules/services/audio/snapserver.nix       | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index a0058d668277..b72aba202492 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -421,6 +421,8 @@
 - The paperless module now has an option for regular automatic export of
   documents data using the integrated document exporter.
 
+- The `services.snapserver` module now accepts [extraArgs](options.html.#opt-services.snapserver.extraArgs) allowing users to pass additional arguments to the commandline.
+
 - New options for the declarative configuration of the user space part of ALSA have been introduced under [hardware.alsa](options.html#opt-hardware.alsa.enable), including setting the default capture and playback device, defining sound card aliases and volume controls.
   Note: these are intended for users not running a sound server like PulseAudio or PipeWire, but having ALSA as their only sound system.
 
diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index 86ba7ec7183d..686598c26c8a 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -71,6 +71,7 @@ let
       "--http.port=${toString cfg.http.port}"
     ]
     ++ lib.optional (cfg.http.docRoot != null) "--http.doc_root=\"${toString cfg.http.docRoot}\""
+    ++ cfg.extraArgs
   );
 
 in
@@ -211,6 +212,15 @@ in
         '';
       };
 
+      extraArgs = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [ "--logging.filter debug" ];
+        description = ''
+          Set extra config options or cli flags, that are not covered by other module options
+        '';
+      };
+
       streams = lib.mkOption {
         type =
           with lib.types;
