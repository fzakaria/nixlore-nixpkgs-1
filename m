From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frida tools python module dependency missing
Date: Sun, 05 Jan 2025 19:09:27 +0000
Message-ID: <371221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371221
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I assume we need to mark a dependency of frida package for python module `websockets` so that frida-trace doesn't complain, and so that the user doesn't have to install it seperately to get the package to work.

## Steps To Reproduce

Steps to reproduce the behavior:

1. install the frida-tools
2. run frida trace e.g.; `frida-trace -n Dock -i ""`
error:

## Expected behavior
```
frida-trace -n Dock -i ""       
Traceback (most recent call last):
  File "/nix/store/k5dk631gik1zd524i5qnzxszi4p7qrmb-python3.12-frida-tools-13.6.0/bin/.frida-trace-wrapped", line 6, in <module>
    from frida_tools.tracer import main
  File "/nix/store/k5dk631gik1zd524i5qnzxszi4p7qrmb-python3.12-frida-tools-13.6.0/lib/python3.12/site-packages/frida_tools/tracer.py", line 22, in <module>
    import websockets.asyncio.server
ModuleNotFoundError: No module named 'websockets'
```
## Screenshots

## Additional context

## Metadata
```
nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/sg48xycj9afiybjb6w7mh6fpsi8ixp0z-stdenv-darwin
copying path '/nix/store/sg48xycj9afiybjb6w7mh6fpsi8ixp0z-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/wj2qla569hnxwqfc26imv5hqbxc1rc27-source`
```
## Notify maintainers

@s1341

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371221
