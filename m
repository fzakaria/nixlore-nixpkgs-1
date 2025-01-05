From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: soju with default config: warning: hostname "[myhostname]" is not a fully qualified domain name
Date: Sun, 05 Jan 2025 14:56:48 +0000
Message-ID: <371147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371147
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The default `services.soju.hostName = networking.hostName` (https://github.com/NixOS/nixpkgs/blob/6df24922a1400241dae323af55f30e4318a6ca65/nixos/modules/services/networking/soju.nix#L53) does not work:
> warning: hostname "[myhostname]" is not a fully qualified domain name

According to the documentation of `networking.hostName` (https://github.com/NixOS/nixpkgs/blob/d29ab98cd4a70a387b8ceea3e930b3340d41ac5a/nixos/modules/tasks/network-interfaces.nix#L456-L483) the host name must not be a FQDN, while soju apparently expects one.

`networking.fqdn` is most likely a better default for `services.soju.hostName`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. `services.soju.enable = true`
2. `sudo nixos-rebuild switch`
3. Notice `warning: hostname "[myhostname]" is not a fully qualified domain name` in `journalctl -u soju`

## Expected behavior

Soju starts without warning.

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

@azahi, @malte-v, @jtbx

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371147
