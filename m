From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: only follows 1 layer of symlink to find flake
Date: Fri, 21 Feb 2025 20:30:56 +0000
Message-ID: <384035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384035
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In https://github.com/NixOS/nixpkgs/blob/3ac3a47fd4705dde1e2138cb184800dff7b3505b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py#L138-L147 , it does follow *one* layer of symlink in order to find the flake, but I have my system configured using `environment.etc."nixos/flake.nix".source = "/home/fivie/dotfiles/flake.nix";
`, which seems to make two layers

```
# ls -l /etc/nixos/flake.nix /etc/static/nixos/flake.nix 
lrwxrwxrwx - root 21 Feb 20:10 -- /etc/nixos/flake.nix -> /etc/static/nixos/flake.nix
lrwxrwxrwx - root  1 Jan  1970 -- /etc/static/nixos/flake.nix -> /home/fivie/dotfiles/flake.nix
```

standard nixos-rebuild handles this fine, but nixos-rebuild-ng complains about

```
# sudo nixos-rebuild test
[sudo] password for fivie: 
warning: Git tree '/home/fivie/dotfiles' is dirty
building the system configuration...
error: 'flake.nix' file of flake 'path:/etc/static/nixos?lastModified=1&narHash=sha256-PxJ3LTVFtFysWWj2Abcy0qsm4n1kXk74rtQOUV3QPd0%3D' escapes from '/nix/store/lwj6f6w46rfpd920cg8kfps0hb3d07qi-source'
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/static/nixos#nixosConfigurations.iridium.config.system.build.toplevel']' returned non-zero exit status 1.
```

### Steps to reproduce

1. Have your system configured using flakes in a directory other than `/etc/nixos/flake.nix`
2. Use `environment.etc."nixos/flake.nix".source` to make a symlink to where your system is configured
3. Set `system.rebuild.enableNg = true;`
4. Run `sudo nixos-rebuild test` (just `build` doesn't seem to cause a failure)

### Expected behaviour

nixos-rebuild should follow both symlinks and correctly find my flake location

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

# nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/s1fbk6a410xn8vcaj54iqv22agyn0ria-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250216.d74a233`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/fivie/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/fivie/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/fivie/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/fivie/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fanfh9f24yp4znggp9wa5js80y62y3bl-lix-2.92.0/share`
 - channels([redacted old username]): `""`
 - nixpkgs: `/nix/store/s1fbk6a410xn8vcaj54iqv22agyn0ria-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/384035
