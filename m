From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firewall.service failure on upgrade
Date: Sat, 21 Sep 2024 16:03:32 +0000
Message-ID: <343533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343533
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `nixos-rebuild switch` on 24.05 I got the following error:
```
Job for firewall.service failed.                                                                                                                         
See "systemctl status firewall.service" and "journalctl -xeu firewall.service" for details.
```
I don't get an error if I run it again.
```
$ systemctl status firewall.service
...
Sep 21 15:41:12 djmuk2 systemd[1]: Reloading Firewall...
Sep 21 15:41:12 djmuk2 firewall-reload[218635]: Warning: Extension policy revision 0 not supported, missing kernel module?
Sep 21 15:41:12 djmuk2 firewall-reload[218635]: iptables v1.8.10 (nf_tables):  RULE_APPEND failed (No such file or directory): rule in chain nixos-fw-rpfilter
Sep 21 15:41:12 djmuk2 firewall-reload[218565]: Failed to reload firewall... Stopping
Sep 21 15:41:12 djmuk2 systemd[1]: firewall.service: Control process exited, code=exited, status=1/FAILURE
Sep 21 15:41:12 djmuk2 systemd[1]: Reload failed for Firewall.
```
journalctl doesn't appear to show any extra information.

I have the following in my config:
```
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      113
      2222
    ];
  };
```
I also have `services.sshguard.enable = true;`

### Notify maintainers

I'm not sure who to tag here. @izorkin is listed as maintainer for nftables, and @fpletz for iptables. Sorry if you aren't the right people to tag.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 24.05 (Uakari), 24.05.5197.944b2aea7f0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(djm): `"home-manager-23.05.tar.gz, unstable"`
 - channels(root): `"nixos-24.05, sops-nix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343533
