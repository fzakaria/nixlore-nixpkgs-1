From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Wed, 18 Jun 2025 03:51:25 +0000
Message-ID: <359191.c2982577523@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2982577523
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The presence of `meta.description` seems indeed to be what determines whether `meta.position` currently is overridden or not, TIL.

This is `elf-header-real` on `master`:

```
$ nix eval --log-format raw --file default.nix elf-header-real.meta --json | jq '{position, maintainersPosition}'
{
  "position": "/home/pbsds/repos/nixpkgs/master/pkgs/by-name/el/elf-header-real/package.nix:39",
  "maintainersPosition": {
    "column": 11,
    "file": "/home/pbsds/repos/nixpkgs/master/pkgs/development/libraries/glibc/common.nix",
    "line": 345
  }
}
```

If I comment out the `meta.description`:

```
$ nix eval --log-format raw --file default.nix elf-header-real.meta --json | jq '{position, maintainersPosition}'
{
  "position": "/home/pbsds/repos/nixpkgs/master/pkgs/development/libraries/glibc/default.nix:218",
  "maintainersPosition": {
    "column": 11,
    "file": "/home/pbsds/repos/nixpkgs/master/pkgs/development/libraries/glibc/common.nix",
    "line": 345
  }
}
```

Interestingly the new `maintainersPosition` is not overridden like `position` is, meaning we now have a difference in behavior on our hands.

I don't think we should ban inheriting all attributes from `meta` without aid from CI. Otherwise it would just cause lot of toil, review cycles, and discord. 
If we want to fix this properly we could have mkDerivation add a `__dontInheritMe` to `meta` which is disallowed when `config.checkMeta=True`. To avoid the maintenance burden and verbosity of `inherit (parent.meta) ...;` we could also introduce a `inheritSafeMeta` derivation attribute. This will also make it way easier to fix all cases with a treewide before we enable the `checkMeta` check.

What do you think @emilazy @eclairevoyant?
