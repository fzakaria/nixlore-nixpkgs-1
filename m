From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave with NIXOS_OZONE_WL, no video encode acceleration
Date: Sat, 06 Apr 2024 09:23:54 +0000
Message-ID: <302054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302054
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When brave browser is started with NIXOS_OZONE_WL=1 on wayland, it starts without video encode acceleration

### Steps To Reproduce
Steps to reproduce the behavior:
1.  Start brave on wayland with `NIXOS_OZONE_WL` env
2.  Go to `brave://gpu/`


### Expected behavior
Video encode acceleration should be enabled

### Screenshots
With `NIXOS_OZONE_WL`:
![1](https://github.com/NixOS/nixpkgs/assets/28183516/6c491c8e-0806-49a7-900b-bbc8066465a4)
Without:
![0](https://github.com/NixOS/nixpkgs/assets/28183516/c5cc379a-63a6-41e6-a7be-66641c8e2e58)


### Additional context
It seems adding another `--enable-features=` is overwriting previous one, so with `NIXOS_OZONE_WL` `--enable-features=VaapiVideoDecoder,VaapiVideoEncoder` is getting overwritten by `--enable-features=WaylandWindowDecorations`


### Notify maintainers

@uskudnik @rht @JeffLabonte @nasirhm  @buckley310 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2-zen2, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302054
