From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XDG_CONFIG_HOME may not be set when Guix profile-relative env vars are initialized
Date: Mon, 08 Jul 2024 22:54:47 +0000
Message-ID: <325666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325666
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since Guix and Nix profiles are very similar, the Guix module adds the Guix default user profile to `environment.profiles`.

https://github.com/NixOS/nixpkgs/blob/21aed90c1e79c4928d74ed2e2c64d17d99eaa13a/nixos/modules/services/misc/guix/default.nix#L29-L32

Via `environment.profileRelativeSessionVariables`, variables like PATH and INFOPATH are modified for each profile. But `XDG_CONFIG_HOME` may not be set when the modifications occur, leading to broken path components starting with `/guix/current`.

### Steps To Reproduce

1. Enable the Guix module
2. Log in with GNOME (others?)
3. Observe broken components like `/guix/current/info` in INFOPATH

### Expected behavior

`XDG_CONFIG_HOME` should fall back to `$HOME/.config`. This might require using a mechanism other than `environment.profiles`, not sure.

### Notify maintainers

@foo-dogsquared
@cafkafk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
lh@hal $ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325666
