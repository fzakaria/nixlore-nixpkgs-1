From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `virtualisation.containers` uses outdated configuration format
Date: Thu, 11 Jan 2024 14:31:28 +0000
Message-ID: <280288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280288
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [`virtualisation.containers`](https://github.com/NixOS/nixpkgs/blob/317484b1ead87b9c1b8ac5261a8d2dd748a0492d/nixos/modules/virtualisation/containers.nix) module; specifically the `registries` bits generate the deprecated Version 1 Format of `/etc/containers/registries.conf`: https://github.com/containers/image/blob/f87d1edcbc2555ee59ac3ebf3f61feddba22b457/docs/containers-registries.conf.5.md


### Steps To Reproduce
-

### Expected behavior
- Version 2 format of `/etc/containers/registries.conf` is created
- All features of the version 2 format is exposed via `virtualisation.containers.registries`

### Screenshots
-

### Additional context
This poses a problem since v1 only allows a subset of the configuration options v2 does; specifically the configuration of registry mirrors is not possible with this approach.

### Notify maintainers
(via teams/podman)
@saschagrunert
@vdemeester



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 24.05 (Uakari), 24.05.20240109.4b0751b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280288
