From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: systemd hardening in NixOS
Date: Wed, 29 Jan 2025 22:03:19 +0000
Message-ID: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Idea
Systemd allows for hardening services using service config options documented in [`man systemd.exec`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html)

Currently, these hardening features are barely used, with even a minimal installation of NixOS having many many services running completely without confinement. This issue is my attempt to track progress in this effort, make related issues and PRs searchable, and generally improve the situation.

# Methodology

- Install NixOS with few system services
- run `systemd-analyze security`
- select an important service that has bad confinement
- improve it by setting `systemd.services.<name>.serviceConfig.<hardening options>`
- if possible and feasible, run (and potentially add) nixos tests to ensure correct functionality
- open PRs adding these improvements to the service modules already existing within nixos.

The goal is to have these hardening features sensible and stable enough to "just work". There should be no need for an opt-in toggle that is as inaccessible as the weirdness with current hardened profile. NixOS should be (more) secure by default.

# Help wanted

Testing these things is hard, and some of these changes are likely to cause regressions by accident. While ideally all the PRs see testing before a merge, it is naive to assume no mistakes will happen. Please report regressions (potentially linking this tracking issue) if bad confinements make their way into unstable.

To help prevent bad changes ending up in unstable, please test and review PRs linked in this list. Yes, these will be module update PRs. However, testing is relatively simple: it is sufficient to just add the hardening options to `systemd.services.<name>.serviceConfig` explicitly on a local config.

# Progress and related PRs/Issues
- [ ] acpid: https://github.com/NixOS/nixpkgs/pull/377786
- [ ] auditd (critical to not have regressions)
- [x] bluetooth: https://github.com/NixOS/nixpkgs/pull/377927
- [ ] dbus-broker
- [ ] getty (quite complex)
- [x] homepage-dashboard: https://github.com/NixOS/nixpkgs/pull/377886
- [x] minio: https://github.com/NixOS/nixpkgs/pull/377887
- [ ] NetworkManager{,-dispatcher}
- [ ] nix-daemon (critical to not have regressions): https://github.com/NixOS/nixpkgs/issues/141991
- [ ] nscd
- [ ] ntpd-rs: https://github.com/NixOS/nixpkgs/pull/372009
- [x] open-webui: https://github.com/NixOS/nixpkgs/pull/377884
- [ ] postfix: https://github.com/NixOS/nixpkgs/pull/76604
- [ ] singbox: https://github.com/NixOS/nixpkgs/pull/379316
- [ ] sshd (critical to not have regressions)
- [ ] systemd-ask-password-*
- [x] wpa_supplicant https://github.com/NixOS/nixpkgs/pull/427528
- [ ] zpool-trim

This list is intended to be updated as more PRs and Issues pop up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377827
