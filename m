From: "CoderThomasB" <CoderThomasB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `Hamster` application crashes upon start-up
Date: Sat, 17 Feb 2024 02:50:40 +0000
Message-ID: <289433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289433
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installed and run, the 'hamster' application crashes with an error about gettext and bind_textdomain_codeset.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. `nix-shell -p hamster --run hamster`

### Expected behaviour
The application does not crash and display it's normal GUI

### Screenshots
```
Traceback (most recent call last):
  File "/nix/store/wdb3brr9fsf84mf4ansihsccnni4q046-hamster-3.0.2/bin/.hamster-wrapped", line 416, in <module>
    i18n.setup_i18n()
  File "/nix/store/wdb3brr9fsf84mf4ansihsccnni4q046-hamster-3.0.2/lib/python3.11/site-packages/hamster/lib/i18n.py", line 24, in setup_i18n
    module.bind_textdomain_codeset('hamster','utf8')
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'gettext' has no attribute 'bind_textdomain_codeset'
```
### Additional context

None

### Notify maintainers

@fabianhauser

### Metadata
```console
[thomas@thomas-desktop:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.3684.f4a8d6d5324c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289433
