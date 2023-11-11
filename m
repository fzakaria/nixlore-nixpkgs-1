From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix does not clean the remaining files
Date: Sat, 11 Nov 2023 13:36:07 +0000
Message-ID: <266858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266858
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nix does not clean the remaining files

### Steps To Reproduce
Steps to reproduce the behavior:
1. vim /etc/nixos/configuration.conf
2. Content of the config file
```
{ config, pkgs, ... }:

{
  services.freshrss = {
    enable = true;
    defaultUser = "kcynk";
    passwordFile = "/run/secrets/freshrss";
    dataDir = "/var/lib/freshrss";
    baseUrl = "https://freshrss.localhost";
    database = {
      type = "sqlite";
    };
  };
```
3. sudo nixos-rebuild switch
4. Reboot
5. Delete content related to freshrss service
6. sudo nixos-rebuild switch
7. Reboot
8. Files are still there
```
[kcynk@nixos:/var/lib/freshrss] sudo find / -name 'freshrss'
[sudo] password for kcynk: 
/var/lib/freshrss
/nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos/nixos/pkgs/servers/web-apps/freshrss**

[kcynk@nixos:/var/lib/freshrss] cd /var/lib/freshrss/
[kcynk@nixos:/var/lib/freshrss] ll
total 36
-rw-rw---- 1 992 990    0 11-10 18:49 applied_migrations.txt
drwxrwx--- 2 992 990 4096 11-10 20:59 cache
-rw-rw---- 1 992 990 1688 11-10 19:11 config.php
-rw-rw---- 1 992 990 1688 11-10 19:04 config.php.bak.php
drwxrwx--- 2 992 990 4096 11-10 18:49 extensions-data
drwxrwx--- 2 992 990 4096 11-10 20:59 favicons
drwxrwx--- 2 992 990 4096 11-10 18:49 fever
-rw-rw---- 1 992 990    0 11-10 21:55 index.html
-rw-r--r-- 1 992 990    0 11-10 19:39 last_update.txt
drwxrwx--- 4 992 990 4096 11-10 18:49 PubSubHubbub
drwxrwx--- 2 992 990 4096 11-10 18:49 tokens
drwxrwx--- 4 992 990 4096 11-10 18:49 users

```
9. Executing following commands:
- nix-collect-garbage -d
- nix-collect-garbage
- nix-store --gc
10. Files still there
11. 
```
[kcynk@nixos:/var/lib/freshrss] sudo nix-store --query --roots /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos/nixos/pkgs/servers/web-apps/freshrss/
/nix/var/nix/profiles/per-user/root/channels-3-link -> /nix/store/18ic13fhdq5mgdnhym22pz2a20pci571-user-environment
/proc/13969/environ -> /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos
/proc/13971/environ -> /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos
```

### Expected behavior
Old files should be deleted after rebuild or after one of mentioned command

### Metadata
```
[kcynk@nixos:/var/lib/freshrss] nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.75 MiB download, 10.18 MiB unpacked):
  /nix/store/h5pshzq92r2xcv6w1p10cmkar4nyv0xp-file-5.45
  /nix/store/azkk9647ivcaa29fpb8viwj879q7yjw4-gnu-config-2023-07-31
  /nix/store/9dh2csn531by6b1vr9jv85v4k17xwkid-gnumake-4.4.1
  /nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0
  /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux
  /nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/azkk9647ivcaa29fpb8viwj879q7yjw4-gnu-config-2023-07-31' from 'https://cache.nixos.org'...
copying path '/nix/store/h5pshzq92r2xcv6w1p10cmkar4nyv0xp-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9dh2csn531by6b1vr9jv85v4k17xwkid-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11pre544052.85f1ba3e5167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Related issue:
https://github.com/NixOS/nix/issues/6141

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266858
