From: "mattiasflodin" <mattiasflodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vivaldi crashes on specific web pages
Date: Sun, 28 Apr 2024 08:47:20 +0000
Message-ID: <307424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307424
X-GitHub-Login: mattiasflodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vivaldi crashes with a "read out of range" error on various sites (always the same URLs), for example Stack Overflow and Atlassian's login page.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Vivaldi, preferably from a terminal.
2. Visit https://id.atlassian.com/login or https://stackoverflow.com/.
3. .Wait 2-3 seconds.

### Expected behavior
The page displays and I can work with it.

### Observed behavior
```
[0428/103306.693385:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0428/103306.693750:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0428/103306.693763:ERROR:process_memory_range.cc(75)] read out of range
[1]    4482 segmentation fault (core dumped)  vivaldi
```
I have tried the same thing in Ubuntu and on Windows; this behavior was only reproducible on NixOS.

### Notify maintainers
@otwieracz @badmutex 

### Metadata
I am running Vivaldi 6.2.3105.58 stable (the unstable channel is among my channels but it's for other packages). The same issue happens both with just the default vivaldi package configuration, and with
```
(vivaldi.override {
  proprietaryCodecs = true;
  enableWidevine = true;
})
vivaldi-ffmpeg-codecs
widevine-cdm
```

`nix-shell -p nix-info --run "nix-info -m"` output:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.6510.a5e4bbcb4780`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.11, nixos-unstable"`
 - channels(mattias): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307424
