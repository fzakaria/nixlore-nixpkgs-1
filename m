From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: remove version checks for unsupported GHC
Date: Wed, 31 Jan 2024 20:46:58 +0000
Message-ID: <284477.r1854802894@nixpkgs.nixlore.dev>
In-Reply-To: <284477@nixpkgs.nixlore.dev>
References: <284477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284477#pullrequestreview-1854802894
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've looked into the rebuilds with my iffy, [hand rolled tool](https://github.com/openlab-aux/vuizvui/blob/master/pkgs/sternenseemann/rust/nix-env-diff.rs) and discovered that all commits cause a full set rebuild.

```console
> git fetch origin refs/pull/284477/head
> git checkout FETCH_HEAD~2 && nix-env -f . -qaP --out-path -A haskellPackages > a
> git checkout FETCH_HEAD~1 && nix-env -f . -qaP --out-path -A haskellPackages > b
> git checkout FETCH_HEAD && nix-env -f . -qaP --out-path -A haskellPackages > c
> nix-env-diff a b | wc -l
14644
> nix-env-diff b c | wc -l
14644
```

Further investigation with `nix-diff` revealed the cause.
