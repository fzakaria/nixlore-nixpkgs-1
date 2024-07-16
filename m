From: "Lunaphied" <Lunaphied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.kernels.linux_lqx
Date: Tue, 16 Jul 2024 19:07:08 +0000
Message-ID: <327719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327719
X-GitHub-Login: Lunaphied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `linuxKernel.kernels.linux_lqx` on x86_64 system

### Build log

```
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `settings.RCU_LAZY.tristate' has conflicting definition values:
       - In `pkgs/os-specific/linux/kernel/common-config.nix': "y"
       - In `structuredExtraConfig': "n"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

### Notify maintainers

@thiagokokada @JerrySM64 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
lunaphied@Ran ~/.config (main) @ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-lqx1, NixOS, 24.11 (Vicuna), 24.11.20240712.7e7c39e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0-dev-pre20240714-1eb5d22
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lunaphied/.config/nix/nix.conf:/nix/store/xqa85cyjmzdf9qdsr86067h5qk37m5n5-plasma-workspace-6.1.2/etc/xdg/nix/nix.conf:/nix/store/h0kgx04wlq9sfq9dc7b1v2bz1wl67k6w-kglobalacceld-6.1.2/etc/xdg/nix/nix.conf:/nix/store/ssx596fk30m7yv0jgdf46mic5sbzm946-baloo-6.3.0/etc/xdg/nix/nix.conf:/home/lunaphied/.config/kdedefaults/nix/nix.conf:/nix/store/xqa85cyjmzdf9qdsr86067h5qk37m5n5-plasma-workspace-6.1.2/etc/xdg/nix/nix.conf:/nix/store/h0kgx04wlq9sfq9dc7b1v2bz1wl67k6w-kglobalacceld-6.1.2/etc/xdg/nix/nix.conf:/nix/store/ssx596fk30m7yv0jgdf46mic5sbzm946-baloo-6.3.0/etc/xdg/nix/nix.conf:/nix/store/xqa85cyjmzdf9qdsr86067h5qk37m5n5-plasma-workspace-6.1.2/etc/xdg/nix/nix.conf:/nix/store/h0kgx04wlq9sfq9dc7b1v2bz1wl67k6w-kglobalacceld-6.1.2/etc/xdg/nix/nix.conf:/nix/store/ssx596fk30m7yv0jgdf46mic5sbzm946-baloo-6.3.0/etc/xdg/nix/nix.conf:/home/lunaphied/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lunaphied/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lunaphied/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lunaphied/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xm6a3lckvhc2q30wcl2914a8478hbl6f-lix-2.91.0-dev-pre20240714-1eb5d22/share`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327719
