From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Tue, 23 Sep 2025 23:28:54 +0000
Message-ID: <409010.rc2373671668@nixpkgs.nixlore.dev>
In-Reply-To: <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev> <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#discussion_r2373671668
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -7,12 +7,10 @@
> [...]
>    cacert ? null,
>    rewriteURL,
> +  mirrors,
>  }:
>  
>  let
> -
> -  mirrors = import ./mirrors.nix;

This will be just

```nix
  mirrors = import ./mirrors.nix // {
    inherit hashedMirrors;
  };
```

I also suggest setting `hashedMirrors` in `mirrors.nix` to:

```nix
  hashedMirrors = throw "Use config.hashedMirrors instead of (import ./pkgs/build-support/fetchurl/mirrors.nix).hashedMirrors"
```

Hopefully nobody did that, but if they did it's a free good error message, and at the same time prevents people from trying to make `mirror://hashedMirrors/...` work.
