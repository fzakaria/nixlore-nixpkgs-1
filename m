From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/targetclid
Date: Fri, 31 Jan 2025 04:54:36 +0000
Message-ID: <378196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378196
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the proposed module

As a user that host several VMs on a NixOS host, it would be nice be able to declaratively create iSCSI Target from NixOS.

Something I build recently and can be used as a starter point would be something like this:
```
{ config, options, lib, myLib, pkgs, pkgs-stable, ... }:

with lib;
with myLib;

let
  cfg = config.personal.openiscsi;
in
{
  options.personal.openiscsi = {
    enable = mkEnableOption "openiscsi";
    backingStorePath = mkOption {
      type = types.str;
      default = "/var/lib/targetclid/mydisk.img";
      description = "Path to the file-based backing storage";
    };
    targetIQN = mkOption {
      type = types.str;
      default = "iqn.2025-01.com.example:mytarget";
      description = "iSCSI target IQN";
    };
    initiatorIQN = mkOption {
      type = types.str;
      default = "iqn.2004-10.com.ubuntu:01:dbd9d984ae5b"; # Updated to match Ubuntu's initiator name
      description = "iSCSI initiator IQN";
    };
    storageSize = mkOption {
      type = types.str;
      default = "10G";
      description = "Size of the file-based backing storage";
    };
  };

  config = mkIf cfg.enable {
    services.target = {
      enable = true;
    };

    environment.systemPackages = with pkgs; [ targetcli ];

    systemd.services.targetclid = {
      description = "iSCSI Target CLI Daemon";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.targetcli}/bin/targetclid";
        Restart = "always";
      };
    };

    systemd.services.setup-iscsi-target = {
      description = "Setup iSCSI Target";
      after = [ "targetclid.service" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig.Type = "oneshot";
      script = ''
        set -e
        if ! ${pkgs.targetcli}/bin/targetcli ls /iscsi/${cfg.targetIQN} &>/dev/null; then
          echo "Creating iSCSI backing store"
          mkdir -p $(dirname ${cfg.backingStorePath})
          if [ ! -f ${cfg.backingStorePath} ]; then
            truncate -s ${cfg.storageSize} ${cfg.backingStorePath}
          fi

          echo "Configuring iSCSI target"
          ${pkgs.targetcli}/bin/targetcli <<EOF
/backstores/fileio create myfile ${cfg.backingStorePath}
/iscsi create ${cfg.targetIQN}
/iscsi/${cfg.targetIQN}/tpg1/luns create /backstores/fileio/myfile
/iscsi/${cfg.targetIQN}/tpg1/acls create ${cfg.initiatorIQN}
/iscsi/${cfg.targetIQN}/tpg1 set attribute authentication=0
/saveconfig
EOF
        else
          echo "iSCSI target already configured. Skipping."
        fi
      '';
    };
  };
}
```
I understand tho that the complexity would required a better interface and also analyze what to do on some edge cases, like removing or renaming resources, or trying to change the storage size. Probably some of these cases would have to be handled imperatively but maybe we could think of some solution.

### Additional context

_No response_

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

cc @cleverca22 @zaninime @ajs124

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378196
