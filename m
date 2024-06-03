From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgs.pkgsMusl.ghc for static linking
Date: Mon, 03 Jun 2024 09:27:47 +0000
Message-ID: <316850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316850
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run this on `nixos-24.05`:

```
nix build --expr 'let pkgs = import ./. {}; in pkgs.pkgsMusl.ghc.override { enableRelocatedStaticLibs = true; enableShared = false; }' --impure
```

### Build log

```
ghc-musl> # cabal-copy (for _build/stage1/lib/package.conf.d/rts-1.0.2.conf)
ghc-musl> # cabal-configure (for _build/stage1/utils/hp2ps/setup-config)
ghc-musl> | Run GhcPkg Recache Stage1: none => none
ghc-musl> | Copy package 'ghc-prim'
ghc-musl> # cabal-copy (for _build/stage1/lib/package.conf.d/ghc-prim-0.10.0.conf)
ghc-musl> 0;Finished in 30m34sError, rule finished running but did not produce file:
ghc-musl>   _build/stage1/lib/x86_64-linux-ghc-9.6.5/libHSrts-1.0.2-ghc9.6.5.so
ghc-musl> Build failed.
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@maralorn 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240512.44072e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/5aisrjwl924wyzkv6w79y6j6h51syqbc-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316850
