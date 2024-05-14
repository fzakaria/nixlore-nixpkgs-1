From: "Artoria2e5" <Artoria2e5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.geoclue2: no way to add [static-source]
Date: Tue, 14 May 2024 08:22:49 +0000
Message-ID: <311595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311595
X-GitHub-Login: Artoria2e5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[geoclue.conf](https://manned.org/geoclue.5) offers a  `[static-source]` section. This section is not exposed in `services.geoclue2`, nor is there a way to inject arbitrary INI sections.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/desktops/geoclue2.nix
2. grep for "static-souce"
3. I guess?

### Expected behavior
There should either be a way to inject arbitrary config (in the style of `font.fontconfig.localConf`), or a nix-ized mapping for static-source.

### Screenshots
None.

### Additional context
I have a mostly static computer that accesses the Internet through a "VPN" (actually a sing-box proxy). Ever since Mozilla Location Service went down, geoclue has been using just geoip, which puts me on the wrong side of the Pacific. I would like to use `[static-source].enable = true` to pin down a known-good location.

I *might* also require a way to write to the `geolocation` file in geoclue's own `etc`. A symlink out to `/etc` (non-static) might do, I don't know.

### Notify maintainers

If I am reading the source correctly, that would be the pantheon people: @davidak @bobby285271

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05pre616726.7bb2ccd8cdc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311595
