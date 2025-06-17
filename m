From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: confusing warning with `--use-remote-sudo` -> `--sudo` transition
Date: Tue, 17 Jun 2025 16:57:11 +0000
Message-ID: <417609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417609
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am (I think) currently running a system with the legacy nixos-rebuild, switching into a configuration which will use nixos-rebuild-ng. When using the deprecated `--use-remote-sudo`, I get a warning:

```console
$ nixos-rebuild --log-format multiline --flake ~/src/perihelion#default --use-remote-sudo switch
nixos-rebuild: warning: --use-remote-sudo is deprecated, use --sudo instead
```

but if I ctrl-c that and try using the new flag, I get an error:

```console
$ nixos-rebuild --log-format multiline --flake ~/src/perihelion#default --sudo switch
/run/current-system/sw/bin/nixos-rebuild: unknown option `--sudo'
```

Since the deprecation warning goes away with `--fast`, I presume this is limited to the exact situation I'm in, where the nixos-rebuild command must be acceptable to both nixos-rebuild and nixos-rebuild-ng – as soon as my system uses nixos-rebuild-ng, I'll never see this again. I wonder if there's any way nixos-rebuild-ng could detect that it has been run by the legacy nixos-rebuild and avoid printing this deprecation warning, though.

### Steps to reproduce

1. Boot a configuration using legacy nixos-rebuild
2. `nixos-rebuild switch` to a configuration using nixos-rebuild-ng

### Expected behaviour

There is no *problem* for now – but it's a little confusing. And if nixos-rebuild-ng stops accepting `--use-remote-sudo` any time soon, the migration path from nixos-rebuild to nixos-rebuild-ng is nonobvious.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ash/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ash/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ash/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ash/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1gy9ax810zrn719m3r71564ckq39yc31-lix-2.93.0/share`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`



### Notify maintainers

@thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417609
