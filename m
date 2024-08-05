From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: my user channel on NixOS is "stuck" on 23.11, even with my channel being at 24.05
Date: Mon, 05 Aug 2024 15:46:50 +0000
Message-ID: <332515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332515
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I check my channel with `nix-channel --list`, it outputs `nixos https://channels.nixos.org/nixos-24.05`.
However, when I check with `nix-info -m`, I get
```
- channels(root): `"nixos-24.05"`
- channels(username1): `"nixos-23.11"`
```
Updating the channel does nothing.
Removing the user channel (in which case user should use the root channel) also does nothing.

`printenv NIX_PATH` result is
```
printenv NIX_PATH has
/home/username1/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```
`sudo printenv NIX_PATH` result is
```
nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```
The only 23.11 reference aside from `system.stateVersion = "23.11";` I can find is one `manifest.nix` with
```
[ { meta = { }; name = "nixos-23.11"; out = { outPath = "/nix/store/g9cgw9hf2ksmqf0rvnh0j91j7rf7nlcy-nixos-23.11"; }; outPath = "/nix/store/g9cgw9hf2ksmqf0rvnh0j91j7rf7nlcy-nixos-23.11"; outputs = [ "out" ]; system = "builtin"; type = "derivation"; } ]` b
```
### Steps To Reproduce
Steps to reproduce the behavior:
Unknown

### Expected behavior
My user's Nix channel updating

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.05 (Uakari), 24.05.2780.53e81e790209`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05"`
 - channels(username1): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332515
