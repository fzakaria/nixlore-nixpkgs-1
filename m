From: "lebensterben" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunarvim: pinning neovim to 0.9.2 for compatibility
Date: Mon, 27 May 2024 20:54:29 +0000
Message-ID: <315186.c2134038543@nixpkgs.nixlore.dev>
In-Reply-To: <315186@nixpkgs.nixlore.dev>
References: <315186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315186#issuecomment-2134038543
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are somethings for consideration before merging this.

# What is the commit trying to do?

As reported in https://github.com/NixOS/nixpkgs/issues/312971, `lunarvim` stable releases (currently at `1.4.0`) won't run correctly with latest `neovim`.

As suggested by the upstream developer from `lunarvim`, there are two solutions:
1. Using develop branch of `lunarvim` which is **preferred** if we use `v0.10.0+` version of `neovim`.
2. Pinning `neovim` version to `v0.9.5` and keep using release branch of `lunarvim`.

The problem of the first approach is that there might not be any guarantee that the latest `lunarvim` works with the latest `neovim`. And it in turn increases the maintenance burden should the in-compatibility occurs.

Therefore I opted for the second approach here, though it's worth noting that after testing `lunarvim` only works without error with `neovim` `v0.9.0` or `v0.9.2`.

# Why I pull in the tarball of a specific version of `nixos/nixpkgs`?

To pin the version of a dependency package, one can either use a overlay or override version and appropriate attributes of the dependency.

The first approach is discouraged by [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-overlays-argument):

> NOTE: DO NOT USE THIS in nixpkgs.

and meanwhile the second approach hits the error

```txt
       error: function 'legacyWrapper' called with unexpected argument 'neovim-unwrapped'
```

when I tried

```nix
neovim-pinned = neovim.override (neovim-previous: {
  neovim-unwrapped = neovim-previous.neovim-unwrapped.override (neovim-unwrapped-previous: {
    version = "0.9.5";
  });
});
```

whereas `legacyWrapper` is defined [here](https://github.com/NixOS/nixpkgs/blob/bfb7a882678e518398ce9a31a881538679f6f092/pkgs/applications/editors/neovim/utils.nix#L127-L141) and it limits the attributes I can use override for the underlying `neovim-unwrapped` package.

Therefore I have to manually pull in a specific version of `nixos/nixpkgs` tarball that contains `neovim` `v0.9.2`.
