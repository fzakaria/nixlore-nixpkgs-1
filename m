From: "theVakhovskeIsTaken" <theVakhovskeIsTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build profile. There is a conflict [cinnamon, 24.05]
Date: Fri, 26 Jul 2024 19:07:21 +0000
Message-ID: <330243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330243
X-GitHub-Login: theVakhovskeIsTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.cinnamon`

### Build log

```
error: Unable to build profile. There is a conflict for the following files:
         /nix/store/7vqs7f3mgs8vy4wy87rmpd1d3lbj33z4-nemo-emblems-6.2.1/lib/python3.12/site-packages/nemo_emblems-6.2.1.dist-info/RECORD
         /nix/store/9qv171y28k4g5pzzlcfkvz437a2ki33j-nemo-with-extensions-6.2.6/lib/python3.12/site-packages/nemo_emblems-6.2.1.dist-info/RECORD
error: builder for '/nix/store/xpw79v886g224nwfg3n42vq1192z8rad-user-environment.drv' failed with exit code 1
```

### Additional context

When running the installation command, Nix is unable to build the profile due to conflicts between those two packages.

Additionally, this issue is also reproducible on other DE packages such as: `gnome`,`xfce`

This issue might not be reproducible on NixOS, But is reproducible on any non-native Nix installations.

### Metadata

```console
[vak@deniz1 ~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"home-manager, nixgl, nixpkgs"`
 - nixpkgs: `/home/vak/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330243
