From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hostname --fqdn` broken with nsncd
Date: Sun, 15 Oct 2023 20:29:54 +0000
Message-ID: <261269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261269
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`hostname --fqdn` only returns the hostname, even when both `networking.hostName` and `networking.domain` are set.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `networking.hostName` and `networking.domain`.
2. Run `hostname --fqdn`.

### Expected behavior

`hostname --fqdn` should return the FQDN defined by `networking.hostName` and `networking.domain`.

### Additional context

The breakage happens when `nsncd` is used, which is now the default in NixOS after https://github.com/NixOS/nixpkgs/pull/214153. Stopping `nsncd.service` causes `hostname --fqdn` to return the correct value.

`nixosTests.hostname.explicitDomain` reproduces the issue. It broke at fbfe2907af640ba3fb3528ab5e75d9dcd150a0e0, which is when `nsncd` became enabled by default. It's still broken on `master` which is b137e2f8301a29e6fe4369c5b713ec6112e394a9 at time of writing.

Possibly related issues:

- https://github.com/NixOS/nixpkgs/issues/218813
- https://github.com/NixOS/nixpkgs/issues/196934
- https://github.com/NixOS/nixpkgs/issues/132646

### Notify maintainers

@flokli @lukegb @NickCao @rnhmjoj @NinjaTrappeur @mweinelt 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.05 (Stoat), 23.05.20231011.bd1cde4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `""`
 - channels(majiir): `""`
 - nixpkgs: `/nix/store/mbz4hixfgxq5b6vc0k3pp2iglcd4c353-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261269
