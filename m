From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/nullfs
Date: Thu, 03 Jul 2025 17:17:42 +0000
Message-ID: <421873.c3033001732@nixpkgs.nixlore.dev>
In-Reply-To: <421873@nixpkgs.nixlore.dev>
References: <421873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421873#issuecomment-3033001732
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:**

Regarding option `write`.

Upon testing, this option currently supports only a single entry of type FILE.

Specifing multiple files. or type DIRECTORY will not work. When specifying multiple files as a list of strings, separated by a space " ", it failed to store any file data into memory.

From README.md, in [keeping file data](https://github.com/abbbi/nullfsvfs/blob/master/README.md#keeping-file-data) it says **"There is the [possibility] to exclude certain file[s]"** and under todos/ideas it says **"support multiple parameters for write= option"**. So I take it, in a future release, multiple files or directories could be specified.

What I suggest is this.

1. Change "type" for option `write` to a list of strings.
2. Add in the description, that only 1 entry of type FILE must be specified.
3. Add a conditional check to require only one item in the list. Something like this?
```nix
if builtins.length writeFileInMem != 1 then
  builtins.abort "Write option currently supports only 1 entry of type FILE."
else
  ....
```

This is the derivation code I am using, to import as a module in my flake configuration.

```nix
{ lib, pkgs, config, ... }:

with lib;

let
  cfg = config.services.nullfs;
  writeFileInMem = lib.concatStringsSep "" cfg.write;
in
{
  options.services.nullfs = {
    enable = mkOption {
      type = types.bool;
      default = false;
      description = "Enable nullfs sinkhole.";
    };
    mountpoint = mkOption {
      type = types.str;
      default = "/mnt/sinkhole";
      description = "Set mountpoint as mount directory.";
    };
    mode = mkOption {
      type = types.str;
      default = "777";
      description = "Set mode for mount directory.";
    };
    uuid = mkOption {
      type = types.str;
      default = "1000";
      description = "Set uuid for mount directory.";
    };
    guid = mkOption {
      type = types.str;
      default = "1000";
      description = "Set guid for mount directory.";
    };
    write = mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      example = [
        "foo.txt"
      ];
      description = "Keep data for specific file.";
    };
  };

  config = mkIf cfg.enable {
    boot.extraModulePackages = [ config.boot.kernelPackages.nullfs ];
    boot.kernelModules = [ "nullfs" ];
    boot.extraModprobeConfig = ''
      options nullfs mode=${cfg.mode} uuid=${cfg.uuid} guid=${cfg.guid} write=${writeFileInMem}
    '';
    fileSystems."${cfg.mountpoint}" = {
      device = "none";
      fsType = "nullfs";
      options = [
        "mode=${cfg.mode}"
        "uuid=${cfg.uuid}"
        "guid=${cfg.guid}"
        "write=${writeFileInMem}"
      ];
    };
  };
}
```
