From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Fri, 23 Feb 2024 08:44:56 +0000
Message-ID: <287043.c1960932812@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1960932812
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly am I supposed to try? Just enabling `systemd` apparently is not going to work, since the `postCommands` option that contains both, the network config and the ZFS unlocking, is going away.

Something like this should work if you're using `networking.vlans` option:
```nix
{ config, pkgs, ... }:
{
  boot.initrd = {
    systemd = {
      enable = true;
      network.enable = true;
      users.root.shell = "/bin/systemd-tty-ask-password-agent"; # works with zfs
    };
    network.enable = true; # should pick up `networking.vlans` configuration
    network.ssh = {
      enable = true;
      hostKeys = [ "/etc/secrets/initrd/ssh_host_ed25519_key" ];
    };
  };
  networking.useNetworkd = true; # important
}
```
