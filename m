From: "jpaju" <jpaju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix-gpt: 0.15 -> 0.25
Date: Sat, 03 Feb 2024 14:17:08 +0000
Message-ID: <286046.c1925339327@nixpkgs.nixlore.dev>
In-Reply-To: <286046@nixpkgs.nixlore.dev>
References: <286046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286046#issuecomment-1925339327
X-GitHub-Login: jpaju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I cloned the repo and checked out this branch (on M2 Pro Macbook). Then ran:
```
$ cd pkgs/by-name/he/helix-gpt/
$ nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
```
The output was:
```
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
these 3 derivations will be built:
  /nix/store/dmrck22rj9wd1snq955knff12msc8qb7-source.drv
  /nix/store/2yzvlhplkgsfv29brpc6gfin1br0ay8q-helix-gpt-node_modules-0.25.drv
  /nix/store/s5m9sa2w105j54rcm7j6iww12m4cq6wh-helix-gpt-0.25.drv

...

error: hash mismatch in fixed-output derivation '/nix/store/2yzvlhplkgsfv29brpc6gfin1br0ay8q-helix-gpt-node_modules-0.25.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-y8ETFWSg+czhyslKc7muTFRu2q+7eeVyZ7Tea/VCUWY=
error: 1 dependencies of derivation '/nix/store/s5m9sa2w105j54rcm7j6iww12m4cq6wh-helix-gpt-0.25.drv' failed to build
```
So the hash is `y8ETFWSg+czhyslKc7muTFRu2q+7eeVyZ7Tea/VCUWY=`, right?

EDIT: it definitely is because the build succeeds when this hash is set in `pin.json`
