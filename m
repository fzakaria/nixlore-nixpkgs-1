From: "koiuo" <koiuo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.spotifyd.settings` generates invalid config
Date: Sat, 09 Nov 2024 18:41:00 +0000
Message-ID: <354828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354828
X-GitHub-Login: koiuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`services.spotifyd` has recently deprecated its untyped string `config` option, and instead introduced typed attrset `settings`.

The generated TOML config, however,
- is not valid (missing `[global]` section)
- is not validated during the build time

The fact exaggerates the issue, that `spotifyd` won't fail if the `[global]` section is missing. It will silently assume the config is empty.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable spotifyd service
```
    spotifyd = {
      enable = true;
      settings = {
        device_name = "Spotify dongle";
        device_type = "s_t_b"
        use_mpris = false
      };
    };
```
2. observe config generated without the `[global]` section and Spotify ignoring specified options

### Expected behavior
1. The TOML should contain the `[global]` section
2. The TOML should be validated by Nix


### Notify maintainers

@matt1432
https://github.com/NixOS/nixpkgs/issues/344198

### Metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.20240830.6e99f2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354828
