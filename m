From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: order, implicitly added by sysinit.target, between normal units and almost all sysinit units is ignored by nixos-rebuild switch (or test)
Date: Mon, 12 Aug 2024 00:39:04 +0000
Message-ID: <334017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334017
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Quoting the excellent [NixOS manual](https://nixos.org/manual/nixos/unstable/#sec-sysinit-reactivation) as context:
> [`sysinit.target`](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#sysinit.target) is a systemd target that encodes system initialization (i.e. early startup). A few units that need to run very early in the bootup process are ordered to finish before this target is reached. Probably the most notable one of these is `systemd-tmpfiles-setup.service`. We will refer to these units as "sysinit units".
>
> "Normal" systemd units, by default, are ordered AFTER `sysinit.target`. In other words, these "normal" units expect all services ordered before `sysinit.target` to have finished without explicitly declaring this dependency relationship for each dependency. See the [systemd bootup](https://www.freedesktop.org/software/systemd/man/latest/bootup.html) for more details on the bootup process.
>
> When restarting both a unit ordered before `sysinit.target` as well as one after, this presents a problem because they would be started at the same time as they do not explicitly declare their dependency relations.
>
> To solve this, NixOS has an artificial `sysinit-reactivation.target` which allows you to ensure that services ordered before `sysinit.target` are restarted correctly. This applies both to the ordering between these sysinit services as well as ensuring that sysinit units are restarted before "normal" units.

Currently, `sysinit-reactivation.target` ignores almost all sysinit units except `systemd-tmpfiles-resetup.service` (`systemd-tmpfiles-setup.service`):
```console
> systemctl list-dependencies sysinit-reactivation.target --after
sysinit-reactivation.target
● └─systemd-tmpfiles-resetup.service
```
This means order, implicitly added by `sysinit.target`, between normal units and almost all sysinit units is ignored by `nixos-rebuild switch` (or `test`).

### Steps To Reproduce

Issues caused by this:
- https://github.com/NixOS/nixpkgs/issues/317282
  https://github.com/NixOS/nixpkgs/pull/333955 provides a NixOS test as a minimal reproducible example.

### Expected behavior

Order, implicitly added by sysinit.target, between normal units and all sysinit units is not ignored by `nixos-rebuild switch` (or `test`).

- For https://github.com/NixOS/nixpkgs/issues/317282, the NixOS test added in https://github.com/NixOS/nixpkgs/pull/333955 passes.

### Additional context

While a general fix is preferred, there are some efforts to fix this case by case:
- https://github.com/NixOS/nixpkgs/pull/331534 adds order for `systemd-modules-load.service` and `systemd-udevd.service`

### Notify maintainers

@NixOS/systemd @nikstur

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334017
