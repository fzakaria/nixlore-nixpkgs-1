From: "SoniEx2" <SoniEx2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provided tayga service doesn't support SIIT-DC operation (with explicit mappings)
Date: Sun, 07 Apr 2024 16:02:08 +0000
Message-ID: <302381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302381
X-GitHub-Login: SoniEx2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the provided tayga service, it's not really possible to setup explicit mappings. This seems like an oversight.

### Steps To Reproduce
N/A

### Expected behavior
Some sort of `services.tayga.mappings` should exist.

### Screenshots
N/A

### Additional context
It is possible to workaround the issue by sticking them into
```
services.tayga.ipv4.address =
  ''
    192.0.2.1
    map 198.51.100.1 2001:db8::1
  '';
```
but... uh yeah anyway. :sweat_smile:

### Notify maintainers

@hax404 @livingshredder (?)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.2936.428544ae95ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(nixos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302381
