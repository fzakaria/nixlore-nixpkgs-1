From: "e-tho" <e-tho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `colloid-kde` shouldn't install KDE Plasma as a dependency, it can be used with Kvantum
Date: Mon, 18 Dec 2023 21:45:59 +0000
Message-ID: <275282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275282
X-GitHub-Login: e-tho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`colloid-kde` shouldn't install KDE Plasma as a dependency, it can be used with Kvantum
```
nix why-depends /nix/store/9ggi8f97sjfzdw01pxx05651373kg5q6-colloid-kde-unstable-2023-07-04 /nix/store/js3dg05mh72pf426xjp01qqc010b3vm8-plasma-workspace-5.27.10
/nix/store/9ggi8f97sjfzdw01pxx05651373kg5q6-colloid-kde-unstable-2023-07-04
└───/nix/store/js3dg05mh72pf426xjp01qqc010b3vm8-plasma-workspace-5.27.10
```

```
│   │   │   │   │   ├───/nix/store/9ggi8f97sjfzdw01pxx05651373kg5q6-colloid-kde-unstable-2023-07-04
│   │   │   │   │   │   ├───/nix/store/v09frpg8bj4qk58bw2hkkl0ylxkqglwg-kdeclarative-5.112.0-bin [...]
│   │   │   │   │   │   ├───/nix/store/6ih9vy5mvgx1nbadhk6zf0wb2g573scr-plasma-framework-5.112.0-bin [...]
│   │   │   │   │   │   ├───/nix/store/js3dg05mh72pf426xjp01qqc010b3vm8-plasma-workspace-5.27.10 [...]
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `colloid-kde`
2. Check `colloid-kde` dependencies with `nix-store -q --tree /run/current-system`

### Expected behavior
Kvantum and KDE Plasma should be optional dependencies of `colloid-kde`.

### Additional context
I recently noticed that KDE Plasma was installed on my system for no reason, after some research I found the culprit, Colloid-kde installs the entire desktop environment as a dependency. 
I use this theme with `Kvantum` and `qtct` so I don't need KDE.

### Notify maintainers
@romildo 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275282
