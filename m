From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-fprintd service failure
Date: Tue, 16 Jul 2024 09:49:46 +0000
Message-ID: <327612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327612
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
lip 16 11:37:36 work open-fprintd[6823]: Traceback (most recent call last):
lip 16 11:37:36 work open-fprintd[6823]:   File "/nix/store/hj8vs1gm9chc4xmddsv1yhfdy2ipxk4h-python3.11-open-fprintd-0.6/lib/open-fprintd/.open-fprintd-wrapped", line 8, in <module>
lip 16 11:37:36 work open-fprintd[6823]:     from gi.repository import GObject
lip 16 11:37:36 work open-fprintd[6823]:   File "/nix/store/xp672hkr74zb1br0m2hf343l37vsv54d-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/importer.py", line 133, in create_mod>
lip 16 11:37:36 work open-fprintd[6823]:     raise ImportError('cannot import name %s, '
lip 16 11:37:36 work open-fprintd[6823]: ImportError: cannot import name GObject, introspection typelib not found
lip 16 11:37:36 work systemd[1]: open-fprintd.service: Main process exited, code=exited, status=1/FAILURE
```
### Steps To Reproduce
```nix
services.fprintd = {
  enable = true;
  package = pkgs.open-fprintd;
};
```
### Notify maintainers

@scottbot95

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32-hardened1, NixOS, 24.05 (Uakari), 24.05.2780.53e81e790209`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(nix): `""`
 - channels(root): `"chaotic-nyx, home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware, nixos-unstable, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327612
