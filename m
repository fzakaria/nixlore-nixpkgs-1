From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: using dhcpcd can't work without hacky lib.mkForce
Date: Tue, 10 Sep 2024 20:15:07 +0000
Message-ID: <341092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341092
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is no valid natural configuration for `NetworkManager` using `dhcpcd`, despite that being advertised as an option:
```nix
networking.networkmanager.dhcp = "dhcpcd";
```
(I'm using this because networkmanager's internal DHCP suffers from random disconnects on one of our machines)

### Steps To Reproduce
```nix
networking.networkmanager.enable = true;
networking.networkmanager.dhcp = "dhcpcd";
```

### Expected behavior
*works*

### Actual behavior
We somehow get an address, but DNS doesn't get configured. NetworkManager logs are pretty explicit on what went wrong:

`journalctl -xeu NetworkManager`
```
sept. 10 20:32:24 cerberus systemd[1]: Started Network Manager.
░░ Subject: A start job for unit NetworkManager.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit NetworkManager.service has finished successfully.
░░ 
░░ The job identifier is 2576.
sept. 10 20:32:24 cerberus dhcpcd[11811]: read_config: /etc/dhcpcd.conf: No such file or directory
sept. 10 20:32:24 cerberus dhcpcd[11811]: no such user dhcpcd
sept. 10 20:32:24 cerberus dhcpcd[11811]: dhcpcd-10.0.6 starting
sept. 10 20:32:24 cerberus dhcpcd[11811]: read_config: /etc/dhcpcd.conf: No such file or directory
sept. 10 20:32:25 cerberus dhcpcd[11811]: eno2: rebinding lease of 192.168.1.12
sept. 10 20:32:25 cerberus dhcpcd[11811]: eno2: NAK: from 192.168.1.5
sept. 10 20:32:25 cerberus dhcpcd[11811]: eno2: soliciting a DHCP lease
sept. 10 20:32:25 cerberus dhcpcd[11811]: eno2: offered 192.168.1.12 from 192.168.1.10
sept. 10 20:32:25 cerberus dhcpcd[11811]: eno2: leased 192.168.1.12 for 600 seconds
sept. 10 20:32:28 cerberus dhcpcd[12096]: read_config: /etc/dhcpcd.conf: No such file or directory
sept. 10 20:32:28 cerberus dhcpcd[12096]: no such user dhcpcd
sept. 10 20:32:28 cerberus dhcpcd[12096]: dhcpcd-10.0.6 starting
sept. 10 20:32:28 cerberus dhcpcd[12096]: read_config: /etc/dhcpcd.conf: No such file or directory
```

### Additional context

It's clear that NetworkManager expects the `dhcpcd` config file to be available. So the natural next step is to do `networking.dhcpcd.enable = true;`.
Unfortunately that doesn't do anything, because of this:
https://github.com/NixOS/nixpkgs/blob/6afb255d976f85f3359e4929abd6f5149c323a02/nixos/modules/services/networking/dhcpcd.nix#L210
https://github.com/NixOS/nixpkgs/blob/6afb255d976f85f3359e4929abd6f5149c323a02/nixos/modules/services/networking/dhcpcd.nix#L13-L14

So it's also necessary to write `networking.useDHCP = lib.mkForce true;` to get that config file setup.
Otherwise the NetworkManager module disables it itself:
https://github.com/NixOS/nixpkgs/blob/76cd1d22115ad75d8ad2f24f7270850d1fa8c463/nixos/modules/services/networking/networkmanager.nix#L627

However it seems that NetworkManager doesn't expect that `dhcpcd` also already *runs* independently from it (in a systemd service): in that case it also gives errors:

```
sept. 10 20:38:48 cerberus systemd[1]: NetworkManager.service: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
sept. 10 20:38:48 cerberus dhcpcd[12096]: script_status: /nix/store/ac3g4x3pg5x2wgwdcq6xy9lcynk3mns2-networkmanager-1.46.2/libexec/nm-dhcp-helper: WEXITSTATUS 1
```

so it seems that NetworkManager tries to use `dhcpcd` but expects to manage the daemon's process itself.

I've managed to get it working by doing:
```nix
  networking = {
    networkmanager.dhcp = "dhcpcd";
    dhcpcd.enable = true;
    useDHCP = lib.mkForce true;
  };
  systemd.services.dhcpcd.enable = false; # This is the new line
```

In addition to all that was done previously, I disable the otherwise-enabled-by-default `dhcpcd` service so that the `dhcpcd` module ends up only creating the config, and NetworkManager can manage the daemon itself.


I can see two ways to write the modules that would make this work without this weird hack:
1. Have the networkmanager module leave `networking.useDHCP = true`, set `networking.dhcpcd.enable = true` but `systemd.services.dhcpcd.enable = false` when `networking.networkmanager.dhcp ="dhcpcd"`
2. Have the dhcpcd module still create the dhcpcd config files even if `useDHCP` is false, provided that `networking.dhcpcd.enable == true`, and have the networkmanager module set `networking.dhcpcd.enable = true` if `networking.networkmanager.enable == true` and `networking.networkmanager.dhcp = ="dhcpcd"`.
   - So that we don't create those files for nothing if useDHCP is false but nothing otherwise enables dhcpcd, we could have `networking.dhcpcd.enable`'s default value be `config.networking.useDHCP`, instead of just `true`, so that the config files are still not generated if `useDHCP` is false (unless of course `systemd.services.dhcpcd` is explicitly enabled).

2 is probably the cleanest solution of the two.

I imagine there might be other solutions where the `networkmanager` module generates these config files, or makes NetworkManager's dhcpcd use a different config file path.
I'm not sure to what extent the config files generated by the `dhcpcd` module are really ideal for use within the context of `networkmanager` (notably if the `waitip` `dhcpcd` flag is relevant to be enabled in that case).

### Notify maintainers

@jtojnar

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.05 (Uakari), 24.05.20240830.6e99f2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341092
