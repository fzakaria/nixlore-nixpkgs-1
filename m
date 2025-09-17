From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart: support for multiple disks
Date: Wed, 17 Sep 2025 07:47:42 +0000
Message-ID: <389462.c3301738984@nixpkgs.nixlore.dev>
In-Reply-To: <389462@nixpkgs.nixlore.dev>
References: <389462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389462#issuecomment-3301738984
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also reads `repart.d (5)` .conf files from a "global" place, not specific to one block device.
>
> It looks like upstream doesn't consider it as something meant to be used as a multi-disk partitioning tool.
>
> What's your usecase, and did you try to do this on a non-NixOS system? Maybe I'm overlooking something.

I understand that and it's something that has posed limitations on our current project.
The idea is that there is a second hard disk that needs formatting as well but in the current configuration, as it exists in nixpkgs, you can only specify one config.

There are two use cases for this:
* Separate disk for persistent storage, using the root disk for read-only system storage.
* Using external storage as backup storage, allowing for online formatting of any external disk with a specific partition layout.

Both use cases are used, the first one for platforms where it makes sense to swap out the OS disk while keeping the persistent disk attached (Virtual Machines, Cloud) and the second one for a use case with physical hardware where backups are stored on external storage and the backup disk is configured through the web interface. The backend then runs systemd-repart and specifies the config file as such:
```rust
Command::new(opt.systemd_repart_bin.to_str().expect("bug"))
    .args([
        "--dry-run=no",
        "--empty=force",
        &format!("--definitions={}", opt.repartd_backupdisk_conf.to_str().expect("bug")),
        &req_path,
    ])
    .status()
```
which is `systemd-repart --dry-run=no --empty=force --definitions=/path/to/config /dev/disk/...`

Currently, I'm using the following:
```nix
{
  config, lib, pkgs, utils, ...
}:

let
  format = pkgs.formats.ini { listsAsDuplicateKeys = true; };

  makeDefinitionsDirectory = name: partitions:
    utils.systemdUtils.lib.definitions "${name}-repart.d" format (
      lib.mapAttrs (_: v: { Partition = v; }) partitions
    );

  makePartitionAssertions = name: partitions: lib.mapAttrsToList (
    fileName: definition:
    let
      inherit (utils.systemdUtils.lib) GPTMaxLabelLength;
      label = definition.Label or "";
      labelLength = builtins.stringLength label;
    in
    {
      assertion = labelLength <= GPTMaxLabelLength;
      message = ''
        The partition label "${definition.Label}" defined for "${fileName}" is ${toString labelLength} characters long,
        but the maximum label length supported by systemd is ${toString GPTMaxLabelLength}.
      '';
    }
  ) partitions;
in
{
  options = {
    systemd.repartConfig = lib.mkOption {
      type = lib.types.attrsOf (lib.types.submodule {
        options = {
          partitions = lib.mkOption {
            type =
              with lib.types;
              attrsOf (attrsOf (oneOf [ str int bool (listOf str)]));
            default = { };
            example = {
              "50-backups" = {
                Type = "linux-generic";
                UUID = "00000000-0000-4000-9000-000000000160";
                Format = "btrfs";
                Label = "backups";
                Minimize = "off";
                Encrypt = "off";
                SizeMinBytes = "64G";
                SplitName = "-";
                GrowFileSystem = "on";
              };
            };
            description = ''
              Specify partitions according to the regular systemd.repart configuration. See {manpage}`repart.d(t)`.
            '';
          };
        };
      });
      default = { };
      description = ''
        systemd-repart configuration sets. Each attribute name becomes the repart configuration name.
      '';
    };
    systemd.repartConfigDirs = lib.mkOption {
      type = lib.types.attrsOf lib.types.path;
      description = ''
        Mapping from repart configuration name to the generated directory
        containing the corresponding `*.conf` files.
        Derived from `systemd.repartConfig` during evaluation.
      '';
    };
  };

  config = {
    assertions = lib.concatLists (lib.mapAttrsToList
      (name: cfg: makePartitionAssertions name cfg.partitions)
      config.systemd.repartConfig);


    system.build.repartConfigs = lib.mapAttrs' (name: cfg: {
      name = name;
      value = makeDefinitionsDirectory name cfg.partitions;
    }) config.systemd.repartConfig;

    environment.etc = lib.mapAttrs' (name: cfg: {
      name = "${name}-repart.d";
      value.source = config.system.build.repartConfigs.${name};
    }) config.systemd.repartConfig;

    systemd.repartConfigDirs =
      lib.mapAttrs'
        (name: _: lib.nameValuePair name config.system.build.repartConfigs.${name})
        config.system.build.repartConfigs;
  };
}
```
That way I can simply specify multiple repart configurations, and it'll generate them for me without actually doing anything about the systemd-repart service, although it would be fairly trivial to configure a service like `systemd-repart@${name}.service` if desired.
