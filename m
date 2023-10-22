From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SFML segfaults
Date: Sun, 22 Oct 2023 11:51:29 +0000
Message-ID: <262727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262727
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am running Arch Linux, with KDE Plasma 5.27.8 & Xorg 21.1.8.
Nix 2.18.1, on channel nixos-23.05. (Though the issue persists on any version of nixpkgs, as far as I am aware).

When I try to run any application that uses SFML, it segfaults. (Including the ones I build myself)

### Steps To Reproduce
Take, for example, extremetuxracer.

```console
$ nix-shell -p extremetuxracer

[nix-shell:~]$ etr
Segmentation fault (core dumped)

[nix-shell:~]$ echo $?
139

[nix-shell:~]$ which etr
/nix/store/ihn08cikk8zg9rfpxkcxfz13y60iw0df-extremetuxracer-0.8.2/bin/etr
```

### Additional context

Maybe it's an upstream SFML bug, but when I use SFML from Arch repos, things work just fine.
So not sure who to blame: nix, xorg, sfml, arch, or KDE.

### Notify maintainers

@astsmtl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/sandarukasa/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262727
