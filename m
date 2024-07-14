From: "iambeingtracked" <iambeingtracked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Polybar_built_with_mpd_support_doesn=E2=80=99t_have_mpd_support?=
Date: Sun, 14 Jul 2024 06:19:05 +0000
Message-ID: <327025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327025
X-GitHub-Login: iambeingtracked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Polybar built with `mpdSupport = true` doesn't actually have mpd support. Same thing with pulseaudio.

`polybar --version` returns:
```
Features: +alsa -curl -i3 -mpd +network(libnl) -pulseaudio +xkeyboard
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have this in your configuration.nix: |
```
environment.systemPackages = with pkgs; [
(polybar.override {
    mpdSupport = true;
    pulseSupport = true;
})
...
];
```

### Expected behavior
`polybar --version` should return:
```
Features: +alsa -curl -i3 +mpd +network(libnl) +pulseaudio +xkeyboard
```



### Additional context
I thought that it might be the OOM killer, after which I adjusted my machine to have 8 gigabytes of memory and it still doesn't have mpd and pulseaudio support.

### Notify maintainers
@afldcr
@Br1ght0ne
@ckiee
@moni-dz

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.20240707.1948467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/home/maksim/.nix-defexpr/channels/nixpkgs`
```



---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327025
