From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cacche (aarch64-darwin)
Date: Sat, 01 Jun 2024 22:02:50 +0000
Message-ID: <316520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316520
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Build failure after https://github.com/NixOS/nixpkgs/pull/315714

```
$ nix build github:NixOS/nixpkgs#ccache
error: hash mismatch in fixed-output derivation '/nix/store/slqin5zn20zdhsciqw33bp7g4yhk27m0-source.drv':
         specified: sha256-0T9iJXnDX8LffhB/5hsfBNyZQ211f0lL/7dvTrjmiE0=
            got:    sha256-YHSr2pnk17QEdrIHInXX2eBFN9OGjdleaB41VLaqlnA=
error: 1 dependencies of derivation '/nix/store/gp3rhhflvqj9gsiwnpj1r46zxq0zy0sr-ccache-4.10.drv' failed to build
```

### Build log

```
these 2 derivations will be built:
  /nix/store/gpb62wdf1kp9irnpzfdkhv30xskj7rgf-source.drv
  /nix/store/gp3rhhflvqj9gsiwnpj1r46zxq0zy0sr-ccache-4.10.drv
building '/nix/store/slqin5zn20zdhsciqw33bp7g4yhk27m0-source.drv'...
source> trying https://github.com/ccache/ccache/archive/refs/tags/v4.10.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100  564k  100  564k    0     0   449k      0  0:00:01  0:00:01 --:--:--  646k
source> unpacking source archive /private/tmp/nix-build-source.drv-0/v4.10.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/slqin5zn20zdhsciqw33bp7g4yhk27m0-source.drv':
         specified: sha256-0T9iJXnDX8LffhB/5hsfBNyZQ211f0lL/7dvTrjmiE0=
            got:    sha256-YHSr2pnk17QEdrIHInXX2eBFN9OGjdleaB41VLaqlnA=
error: 1 dependencies of derivation '/nix/store/gp3rhhflvqj9gsiwnpj1r46zxq0zy0sr-ccache-4.10.drv' failed to build
```

### Additional context

Hoping this isn't another darwin "case sensitivity" issue.

### Notify maintainers

From the PR:
@Nanotwerp
@kira-bruneau 

From ccache:

@kira-bruneau
@r-burns

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.4`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/x44yrfrlx00rsbab7lqc5f71qwjazb56-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316520
