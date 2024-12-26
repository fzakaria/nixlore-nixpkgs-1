From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos/Opensnitch: Module fails to evaluate if `services.opensnitch.settings.ProcMonitorMethod` is not `ebpf`
Date: Thu, 26 Dec 2024 12:39:53 +0000
Message-ID: <368315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368315
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. Create a NixOS configuration setting `services.opensnitch.settings.ProcMonitorMethod = "proc";`
2. Rebuild
3. Rebuild fails:
```nix
error: A definition for option `services.opensnitch.settings.Ebpf.ModulesPath' is not of type `path'. Definition values:
- In `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source/nixos/modules/services/security/opensnitch.nix': null
```
## Expected behavior
opensnitch documentation lists more than ebpf monitoring method, e.g. [audit](https://github.com/evilsocket/opensnitch/wiki/monitor-method-auditd) which also fails. NixOS exposes these options, so they should work. This means both module eval succeeds and functionality should be as defined by upstream doc.

## Additional context

Initially, the issue is the fact the option field expects path-type, but receives null on anything but ebpf, see https://github.com/NixOS/nixpkgs/blob/6c90912761c43e22b6fb000025ab96dd31c971ff/nixos/modules/services/security/opensnitch.nix#L156-L161

The failing option field was introduced in https://github.com/NixOS/nixpkgs/pull/276468 ~~and seems to not be in use *at all*. Neither code search or the diff in that PR makes use of this option field~~.

Update: upon further inspection, the settings are written to a json file as config for opensnitch. That includes this option. Therefore, this is not dead code and fixing this issue needs some more creativity.

## Metadata
```
fetching path input 'path:/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/grimmauld/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/grimmauld/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/grimmauld/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/grimmauld/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/873hdnqclw6c5kqax9mmw57a72rn4c3h-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

@onny

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368315
