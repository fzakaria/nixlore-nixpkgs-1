From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fc-list report non-existant Oxygen variant
Date: Sat, 11 Nov 2023 11:40:56 +0000
Message-ID: <266843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266843
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fc-list report the existence of /run/current-system/sw/share/fonts/truetype/Oxygen-Sans-Bold.ttf and /run/current-system/sw/share/fonts/truetype/Oxygen-Sans.ttf , which does not exist

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run NixOS
2. execute ``fc-list :fontformat=TrueType | grep Oxygen``
3. It should list
```
/run/current-system/sw/share/fonts/truetype/Oxygen-Sans-Bold.ttf: Oxygen\-Sans:style=Sans-Bold
/run/current-system/sw/share/fonts/truetype/OxygenMono-Regular.ttf: Oxygen Mono:style=Regular
/run/current-system/sw/share/fonts/truetype/Oxygen-Sans.ttf: Oxygen\-Sans:style=Sans-Book
```
, but only the Regular one exist (which make portmod crash)

### Expected behavior
fc-list does not report non-existing fonts

### Additional context
In the Oxygen package, there is indeed only the OxygenMono-Regular.ttf font that is added, despite the installation instruction hinting at more fonts being present. I don’t know how fc-list decide which fonts it should list, given there is no other configuration file in this package that would hint fontconfig over the existance of other Oxygen variant.

### Notify maintainers
There’s someone named volth, but I can’t find it’s github username. @leenaars was the first contributor.

I’ll instead change portmod to gracefully handle non-existing fonts reported by fc-list

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11.20231029.90e85bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(marius): `"home-manager, mariusnur, mlpnur, nixos, nixpkgs, nur, ricenur"`
 - nixpkgs: `/home/marius/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266843
