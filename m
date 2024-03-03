From: "smacz42" <smacz42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Be able to specify conditionFirstBoot in services.systemd
Date: Sun, 03 Mar 2024 23:23:29 +0000
Message-ID: <293112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293112
X-GitHub-Login: smacz42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Systemd has a condition `ConditionFirstBoot` available to services. https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#ConditionFirstBoot=

Searching nixos packages config doesn't display this as an option: https://search.nixos.org/options?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=systemd.services

Also, considering that setting a systemd unit for a build is a recommended way to have things run, in an environment where fleets of containers and/or VMs that function as headless servers (virtualized or otherwise) are deployed, this would potentially be a useful parameter to expose in order to be able to build a machine which as a "startup script" that runs when the server is deployed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to set up the following nixos config:
```
{ config, pkgs, ... }:

{
  # Set up a systemd service
  systemd.services.helloworld = {
    description = "Prints 'hello world' on first boot";
    wantedBy = [ "multi-user.target" ];
    conditionFirstBoot = true;
    script = ''
      echo "Hello World" | tee /first_boot
    '';
  };
}
```
2. Run `nixos-rebuild switch`
3. Error:
```
error: The option `systemd.services.helloworld.conditionFirstBoot' does not exist.
```
### Expected behavior

The ability to set `conditionFirstBoot` on a `systemd.services.<name>` service.

### Notify maintainers

### Metadata
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11-7-pve, NixOS, 23.11 (Tapir), 23.11.3640.56911ef3403a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11.3640.56911ef3403a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293112
