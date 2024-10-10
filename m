From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Thu, 10 Oct 2024 21:16:45 +0000
Message-ID: <345121.c2406053386@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2406053386
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, it would be possible to only enable `listsAsDuplicateKeys` for scripts, but this does not seem to be possible in `pkgs.formats.ini`.

It's a bit unusual, but that can be done using `freeformType`!

```patch
diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index bd3248c1c5a2..c16bbe35d9d0 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -2,8 +2,9 @@
 
 let
   cfg = config.programs.gamemode;
-  settingsFormat = pkgs.formats.ini { listsAsDuplicateKeys = true; };
-  configFile = settingsFormat.generate "gamemode.ini" cfg.settings;
+  settingsFormat = pkgs.formats.ini { };
+  settingsFormatListy = pkgs.formats.ini { listsAsDuplicateKeys = true; };
+  configFile = settingsFormatListy.generate "gamemode.ini" cfg.settings;
 in
 {
   options = {
@@ -15,7 +16,17 @@ in
       };
 
       settings = lib.mkOption {
-        type = settingsFormat.type;
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+          options.custom.start = lib.mkOption {
+            default = [];
+            type = with lib.types; coercedTo str lib.singleton (listOf str);
+          };
+          options.custom.end = lib.mkOption {
+            default = [];
+            type = with lib.types; coercedTo str lib.singleton (listOf str);
+          };
+        };
         default = { };
         description = ''
           System-wide configuration for GameMode (/etc/gamemode.ini).
```

It's a bit odd to be using two versions of `pkgs.formats.ini`, but this seems fine.
