From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/nullfs
Date: Wed, 02 Jul 2025 18:19:44 +0000
Message-ID: <421873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421873
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the proposed module

You would add something this to the derivation.

```nix
{ lib, pkgs, config, ... }:

with lib;

let
  cfg = config.services.nullfs;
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
      type = types.str;
      default = "";
      description = "Keep data for specific file.";
    };
  };

  config = mkIf cfg.enable {
    boot.extraModulePackages = [ config.boot.kernelPackages.nullfs ];
    boot.kernelModules = [ "nullfs" ];
    boot.extraModprobeConfig = ''
      options nullfs mode=${cfg.mode} uuid=${cfg.uuid} guid=${cfg.guid} write=${cfg.write}
    '';
    fileSystems."${cfg.mountpoint}" = {
      device = "none";
      fsType = "nullfs";
      options = [
        "mode=${cfg.mode}"
        "uuid=${cfg.uuid}"
        "guid=${cfg.guid}"
        "write=${cfg.write}"
      ];
    };
  };
}
```

Then, to enable the module with options, the user would do:

```nix
{
    services.nullfs = {
      enable = true;
      mountpoint = "/mnt/sinkhole";
      mode = "777";
    };
}
```

### Additional context

The package is defined as `config.boot.kernelPackages.nullfs` rather than `pkgs.linuxKernel.packages.*.nullfs` so that it matches the exact kernel installed on the users system.

### Notify maintainers

@callumio

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421873
