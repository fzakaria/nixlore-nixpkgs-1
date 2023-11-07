From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: missing per-user profile
Date: Tue, 07 Nov 2023 20:59:06 +0000
Message-ID: <266142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266142
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
after reinstalling NixOS there is no per-user profile for my user

```
> echo $NIX_PATH
/home/evils/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
> nix-env -iA nixpkgs.hello
installing 'hello-2.12.1'
error: opening lock file '/nix/var/nix/profiles/per-user/evils/profile.lock': No such file or directory
> echo $?
1
> ls /nix/var/nix/profiles/per-user/
root
> whoami
evils
>
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. have very weird issue with `nix run` causing a runaway disk usage again
2. reboot and get completely locked out
3. reinstall NixOS with existing config and home partition
4. boot into reinstalled NixOS and attempt to install home-manager
5. HM channel isn't found, passing it in manually fails with profile.lock: No such file or directory (as shown above)

### Expected behavior
it just works

### Screenshots
see terminal output in description

### Additional context
[my config](https://gitlab.com/evils/nixos-config)
[my nixpkgs branch](https://github.com/evils/nixpkgs/tree/4fc3bd27b22f94aae31bc7211a48b2b1b5a52647)

### Notify maintainers
is there a top-level maintainer for NixOS or the user profiles?

### Metadata

```console
- system: "x86_64-linux"
 - host os: Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11.git.3c92ce3f6b55
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.17.1
 - channels(root): "musnix, nixos"
 - nixpkgs: /home/evils/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266142
