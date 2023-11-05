From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: js8call: hamlib issues
Date: Sun, 05 Nov 2023 23:09:47 +0000
Message-ID: <265747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265747
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
js8call unable to talk to FLRig built with different hamlib verisons due to patch applied for hamlib3 in build
"unknown mode requested: DIG"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set radio in JS8Call to FLRig and configure to point to flrig server.
2. In JS8Call using CAT, Data/Pkt (radio has specific user-digital settings), Rig split mode.
3. When JS8Call tries to communicate with rig, errors produced unable to TX.
4. Instead of using DIG setting, will default to PKT instead, which will not work.
5. IF set to USB mode in JS8Call no output on TX  (settings on radio most likely for mic gain etc. as configured differently for digital modes vs traditional SSB)

### Expected behavior
JS8 Should be able to communicate with latest hamlib4x versions to resolve issue. Built from source on raspi and also in vanilla debian without issue to communicate with other apps using latest hamlib version.

### Screenshots
If applicable, add screenshots to help explain your problem.

![Screenshot_20231105_181723](https://github.com/NixOS/nixpkgs/assets/11077277/8e326734-707c-4ca4-b6b7-8764ae6ffb27)
![Screenshot_20231105_181633](https://github.com/NixOS/nixpkgs/assets/11077277/6afbcecd-ed9e-4556-b8da-3d6920863690)
![Screenshot_20231105_181545](https://github.com/NixOS/nixpkgs/assets/11077277/d0f4cdb4-fe4d-498b-88ac-36bed85c78f7)
![Screenshot_20231105_181355](https://github.com/NixOS/nixpkgs/assets/11077277/5a60057c-7079-4701-a9f1-9dfa428cacab)

### Additional context
Same settings as WSJTX, same settings used on other installs of JS8Call. I know there's weird issues with hamlib and the wsjtx-data folder on other distros installed through apt or scripts like Jason's Build-a-pi, usually build from source on other installs because of those reasons.

### Notify maintainers

@mattmelling

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.05 (Stoat), 23.05.4172.bd1cde45c778`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265747
