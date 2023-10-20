From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate from gcc 12 to gcc 13 as a default
Date: Fri, 20 Oct 2023 07:47:53 +0000
Message-ID: <262225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262225
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

At least on `linux` default used `gcc` is `12`. Outdated compilers generally tend to have more unfixed bugs than new ones.

### Additional context
Add any other context about the problem here.

A recent example is https://gcc.gnu.org/PR55522 and `libsodium`'s https://github.com/jedisct1/libsodium/commit/ad4584d45590654b9d863ced90d2b2561d5cfbda where `-Ofast` broke many packages due to `gcc-12` (and older) deficiency.

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231020.d06515a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/run/current-system/sw/share/nixos-flakes/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262225
