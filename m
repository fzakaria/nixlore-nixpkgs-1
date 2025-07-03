From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/nullfs
Date: Thu, 03 Jul 2025 21:46:39 +0000
Message-ID: <421873.c3033766519@nixpkgs.nixlore.dev>
In-Reply-To: <421873@nixpkgs.nixlore.dev>
References: <421873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421873#issuecomment-3033766519
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update 2:

I got it working! 👍

So by making option `write` type 'list', we can future-proof the code to allow for specifying more than one file.

We then perform a conditional check, using `assertions`, to fail with error message if the list contains more than 1 item.

```nix
{ lib, pkgs, pkgs-unstable, config, ... }:

with lib;

let
  cfg = config.services.nullfs;
  optionWriteTypeList = map (f: "write=${f}") cfg.write;
  optionWriteTypeStr = lib.concatMapStringsSep " " (f: "write=${f}") cfg.write;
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
      description = "Keep data in memory for specific file.";
    };
  };

  config = mkIf cfg.enable {
    assertions = lib.optional (optionWriteTypeList != []) {
      assertion = builtins.length optionWriteTypeList == 1;
      message = "Option 'nullfs.write' currently supports only 1 entry of type FILE.";
    };
    boot.extraModulePackages = [ config.boot.kernelPackages.nullfs ];
    boot.kernelModules = [ "nullfs" ];
    boot.extraModprobeConfig = ''
      options nullfs mode=${cfg.mode} uuid=${cfg.uuid} guid=${cfg.guid} ${optionWriteTypeStr}
    '';

    fileSystems."${cfg.mountpoint}" = {
      device = "none";
      fsType = "nullfs";
      options = [
        "mode=${cfg.mode}"
        "uuid=${cfg.uuid}"
        "guid=${cfg.guid}"
      ]
      ++ optionWriteTypeList;

    };
  };
}
```
