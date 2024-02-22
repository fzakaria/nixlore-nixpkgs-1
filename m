From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: whois on nixpkgs-23.11-darwin
Date: Thu, 22 Feb 2024 20:32:47 +0000
Message-ID: <290701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290701
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On Darwin, try to build `whois` using the `nixpkgs-23.11-darwin` channel.¹

¹ I tried this it on an AArch64 MacBook running macOS 14.3.1.

### Build log

Essentially the same as the Hydra failures:

https://hydra.nixos.org/build/250129047/nixlog/2
https://hydra.nixos.org/build/250153655/nixlog/2

### Notify maintainers

@fpletz 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 4 paths will be fetched (1.13 MiB download, 8.59 MiB unpacked):
  /nix/store/1a21vqczm40m4bcpyfk21mh18hpsvzwb-DarwinTools-1
  /nix/store/xnyf3c8pncg7cb8xpkfk0jm462lxkl68-bash-interactive-5.2-p15
  /nix/store/2cb88n5x38xrp152xlrcgpwyxx9qzkla-nix-info
  /nix/store/pwjmx5j6cn5rkvkxw5y7zhgdg4lz4jmp-readline-8.2p7
copying path '/nix/store/1a21vqczm40m4bcpyfk21mh18hpsvzwb-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/pwjmx5j6cn5rkvkxw5y7zhgdg4lz4jmp-readline-8.2p7' from 'https://cache.nixos.org'...
copying path '/nix/store/2cb88n5x38xrp152xlrcgpwyxx9qzkla-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/xnyf3c8pncg7cb8xpkfk0jm462lxkl68-bash-interactive-5.2-p15' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/Users/anders/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290701
