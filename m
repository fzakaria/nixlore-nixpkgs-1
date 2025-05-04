From: "wezzle" <wezzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Sun, 04 May 2025 04:24:49 +0000
Message-ID: <402079.c2848997487@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2848997487
X-GitHub-Login: wezzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried the above solution and so much more to avoid using node20.19 but my configuration always ends up doing just that.
> Any idea ? I am not sure I can do with removing all the applications. I did remove commitlint.
>
>
>
> ``` 
> > make: *** [Makefile:557: test-ci-js] Error 1
>        For full logs, run 'nix log /nix/store/m7gxzgk460q28z52xh211r0gwvz4ak24-nodejs-20.19.0.drv'.
> error: 1 dependencies of derivation '/nix/store/b4qy6cx4qji2v0ddjxvalwiqc0ak77rb-_at_commitlint_slash_cli-19.5.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/xr0k0d98662dsjav2154gbsxxrgf8ja0-home-manager-applications.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/2y641lsgsng52df6brs8919l1pvx6yv5-home-manager-fonts.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/q7ahkg8fr7q16rwqgibn0n5zi6wwpv3a-home-manager-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/3nskpblb0xirfr214ddq7bgggs8cv4sv-lunarvim-1.4.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/wmjlgi9wk2wq2anv18hw8dp0yzpd5rhp-man-paths.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/zqzzgyrbn0a57a3qiv6qxgfkhma5fi40-nodejs-20.19.0-fish-completions.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/m1bcvly40hbsk4spad66qdhz93jyn0xn-pyright-1.1.382.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/cvvx5wj30z5pq3gg24rgmv033ydspj6g-home-manager-generation.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/fj072fylklgz7jmiida3h0zkca2f7zxv-user-environment.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/xz73nfxa7p2b9j29q7m0nn330w1sgz3c-activation-redacted.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/mxwdbasrm90zkd8z0maqhsya94vrbiv5-darwin-system-25.05.760a11c.drv' failed to build
> 
> ```
>
>
>
> Here's my latest config : https://github.com/yassinb-pnvt/nix-darwin

You're only adding the overlay to `pkgs` in your flake.nix, not `pkgs-stable` from which you install `nodejs`
