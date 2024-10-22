From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamPackages.steam-runtime not correctly deprecated
Date: Tue, 22 Oct 2024 22:36:33 +0000
Message-ID: <350562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350562
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building a configuration with steamPackages.steam-runtime on the unstable branch results in
`error: attribute 'steam-runtime' missing`, instead of a deprecation warning or deprecation error.
Like either steamPackages.steamcmd or steamPackages.steamArch


### Steps to reproduce
run 
`nix-shell -p steamPackages.steam-runtime`


## Technical details
output of `nix-shell -p nix-info --run "nix-info -m"`
of the not working version:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241020.1997e4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source`
```

With these versions it does not create the error.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`
```

I'd assume this is the relevant pull request
https://github.com/NixOS/nixpkgs/pull/349109

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350562
