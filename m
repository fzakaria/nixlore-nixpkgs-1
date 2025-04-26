From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: 2.4.0 upgrade broken
Date: Sat, 26 Apr 2025 21:14:11 +0000
Message-ID: <402135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402135
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After upgrading netdata to #390165 I'm running into issue with just the default configuration of `services.netdata.enable = true;`.

Removing/resetting `/var/*/netdata` didn't yield to improvements.

Setting `services.netdata.claimTokenFile = "/run/secrets/netdata";` will make netdata startup fail

Without the claimTokenFile netdata will startup but show the error message of "File does not exist, or is not accessible: " under http://localhost:19999 and http://localhost:19999/v1

http://127.0.0.1:19999/api/v3/info will however serve a JSON successfully.

`claimTokenFile` should probably migrated to `systemd.services.LoadCredential = [ "NETDATA_CLAIM_TOKEN=<claimTokenFile> ]`.

Tested this and it works as a workaround.
`Environment="NETDATA_CLAIM_TOKEN=<my token>"`.

https://learn.netdata.cloud/docs/netdata-cloud/connect-agent-to-cloud#automatically-via-environment-variables

### Steps to reproduce

`services.netdata.enable = true;`

### Expected behaviour

UI accessible

### Screenshots

_No response_

### Relevant log output
```console
Apr 26 21:58:05 italic qa875mlkx1y5fc6nv4gaajss13bd7l46-netdata-claim[2967837]: WARNING: This script is deprecated and will be officially unsupported in the near future. Please either use the kickstart script with the appropriate '--claim-*' options, or directly write out the claiming configuration instead.
Apr 26 21:58:05 italic qa875mlkx1y5fc6nv4gaajss13bd7l46-netdata-claim[2967864]: chown: changing ownership of '/etc/netdata/claim.conf.tmp': Operation not permitted
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05pre789333.f771eb401a46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/pl/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/pl/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/pl/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/pl/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/pl/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jxs248g15qklggm9gfyddq822vkcrfg2-lix-2.91.1/share`
 - channels(pl): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@mkg20001 @rhoriguchi

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402135
