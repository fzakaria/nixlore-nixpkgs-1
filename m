From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/zerotier-systemd-manager
Date: Wed, 19 Mar 2025 10:32:30 +0000
Message-ID: <391248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391248
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the proposed module

in #391247 package allows to monitor zerotier interfaces and update DNS periodically. To use this in NixOS, there should be a module to allow that.

### Additional context

I've done this for my personal use

```nix
{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.services.zerotier-systemd-manager;
in
  {
    options.services.zerotier-systemd-manager = {
      enable = lib.mkEnableOption "Zerotier DNS Update Service";
      package = lib.mkPackageOption pkgs "zerotier-systemd-manager" { };
    };
    config = lib.mkIf cfg.enable {
      assertions = [
        {
          assertion = config.systemd.network.enable;
          message = ''
            This module relies on systemd-networkd to manage DNS records per iterface,
            please enable it with

            systemd.network.enable = true.

            In case you use NetworkManager, you might also need

            systemd.network.wait-online.enable = false;

            See more info on how to enable systemd-networkd in https://nixos.wiki/wiki/Systemd-networkd
          '';
        }
      ];
      systemd.services.zerotier-dns-update = {
        description = "Update zerotier per-interface DNS settings";
        requires = [ "zerotierone.service" ];
        after = [ "zerotierone.service" ];
        serviceConfig = {
          Type = "oneshot";
          ExecStart = "${cfg.package}/bin/zerotier-systemd-manager";
        };
      };
      systemd.timers.zerotier-dns-update = {
        description = "Update zerotier per-interface DNS settings";
        wantedBy = [ "timers.target" ];
        timerConfig = {
          OnStartupSec = "1min";
          OnUnitInactiveSec = "1min";
        };
        unitConfig = {
          Description = "Update zerotier per-interface DNS settings";
        };
      };
    };
  }

```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/391248
