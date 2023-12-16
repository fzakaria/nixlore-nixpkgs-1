From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Constant Moonraker warnings
Date: Sat, 16 Dec 2023 20:27:15 +0000
Message-ID: <273678.c1858923949@nixpkgs.nixlore.dev>
In-Reply-To: <273678@nixpkgs.nixlore.dev>
References: <273678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273678#issuecomment-1858923949
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moonraker provides a script for MainsailOS and FluiddPi which fixes this by [creating a symlink](https://github.com/Arksine/moonraker/blob/6d8cb762ffca1bd151d98e0cec5b66b966965014/scripts/data-path-fix.sh#L59). How about we do the same or add a bind mount to the serviceConfig?

That doesn't work, I've tried it out (symlink), and am currently trying to find a solution here https://github.com/Arksine/moonraker/issues/767 .

It seems like there will be provided a way to opt out, which would be ideal, or if the symlink part worked then it would also be OK.

If symlink worked, then the following could be added to the moonraker module

```
  systemd.tmpfiles.rules = [
    "L /var/lib/moonraker/config/klipper.cfg - - - - /etc/klipper.cfg"
  ];
```

For now I'm just patching the moonraker package using the following (not recommended, hopefully moonraker will be updated soon-ish).

```nix
{ pkgs, ... }:

let
  moonrakerConfigPatch = pkgs.writeText "moonraker-config.patch" ''
diff --git a/moonraker/components/file_manager/file_manager.py b/moonraker/components/file_manager/file_manager.py
index edae73f..7379e0d 100644
--- a/moonraker/components/file_manager/file_manager.py
+++ b/moonraker/components/file_manager/file_manager.py
@@ -194,26 +194,6 @@ class FileManager:
             self.server.register_static_file_handler(
                 "klippy.log", log_path, force=True)
 
-        # Validate config file
-        cfg_file: Optional[str] = paths.get("config_file")
-        cfg_parent = self.file_paths.get("config")
-        if cfg_file is not None and cfg_parent is not None:
-            cfg_path = pathlib.Path(cfg_file).expanduser()
-            par_path = pathlib.Path(cfg_parent)
-            if (
-                par_path in cfg_path.parents or
-                par_path.resolve() in cfg_path.resolve().parents
-            ):
-                self.server.remove_warning("klipper_config")
-            else:
-                self.server.add_warning(
-                    "file_manager: Klipper configuration file not located in "
-                    "'config' folder.\n\n"
-                    f"Klipper Config Path: {cfg_path}\n\n"
-                    f"Config Folder: {par_path}",
-                    warn_id="klipper_config"
-                )
-
     def validate_gcode_path(self, gc_path: str) -> None:
         gc_dir = pathlib.Path(gc_path).expanduser()
         if "gcodes" in self.file_paths:
'';
in {
  services.moonraker = {
    package = pkgs.moonraker.overrideAttrs (fAttrs: pAttrs: {
      patches = [ moonrakerConfigPatch ];
    });
  };
}
```
