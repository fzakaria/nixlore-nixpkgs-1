From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: xiaomi_home ping core dumps cause of capset
Date: Wed, 19 Feb 2025 08:35:03 +0000
Message-ID: <383276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383276
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```
2月 20 00:14:33 home-router hass[2439]: 2025-02-20 00:14:33.088 ERROR (MainThread) [homeassistant.components.homeassistant_alerts.coordinator] Error requesting homeassistant_alerts data: Cannot connect to host alerts.home-assistant.io:443 ssl:default [None]
2月 20 00:14:45 home-router systemd-coredump[3974]: [🡕] Process 3970 (ping) of user 286 dumped core.

Module libunistring.so.5 without build-id.
Module libidn2.so.0 without build-id.
Module libcap.so.2 without build-id.
Stack trace of thread 3970:
#0  0x00007f5db8f1b5eb capset (libc.so.6 + 0x11b5eb)
#1  0x00007f5db9140c68 n/a (libcap.so.2 + 0x3c68)
#2  0x0000000000407c3c n/a (n/a + 0x0)
ELF object binary architecture: AMD x86-64
2月 20 00:14:45 home-router systemd-coredump[3978]: [🡕] Process 3968 (ping) of user 286 dumped core.

Module libunistring.so.5 without build-id.
Module libidn2.so.0 without build-id.
Module libcap.so.2 without build-id.
Stack trace of thread 3968:
#0  0x00007f9a9151b5eb capset (libc.so.6 + 0x11b5eb)
#1  0x00007f9a91743c68 n/a (libcap.so.2 + 0x3c68)
#2  0x0000000000407c3c n/a (n/a + 0x0)
ELF object binary architecture: AMD x86-64
2月 20 00:14:45 home-router systemd-coredump[3975]: [🡕] Process 3972 (ping) of user 286 dumped core.

Module libunistring.so.5 without build-id.
Module libidn2.so.0 without build-id.
Module libcap.so.2 without build-id.
Stack trace of thread 3972:
#0  0x00007fba1e71b5eb capset (libc.so.6 + 0x11b5eb)
#1  0x00007fba1e8ebc68 n/a (libcap.so.2 + 0x3c68)
#2  0x0000000000407c3c n/a (n/a + 0x0)
ELF object binary architecture: AMD x86-64
```

### Steps to reproduce

start the service and see journalctl:

- systemctl restart home-assistant.service
- journalctl -u home-assistant.service -f

### Expected behaviour

no coredump log printed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.25.5`
- nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

- @fabaff
- @mweinelt 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383276
