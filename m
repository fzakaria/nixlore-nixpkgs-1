From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve comments on `haskellPackages` for static builds
Date: Wed, 25 Sep 2024 18:34:42 +0000
Message-ID: <320086.rc1775768464@nixpkgs.nixlore.dev>
In-Reply-To: <320086.patch.b7e5a1c92bd4@nixpkgs.nixlore.dev>
References: <320086@nixpkgs.nixlore.dev> <320086.patch.b7e5a1c92bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320086#discussion_r1775768464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15877,9 +15877,21 @@ with pkgs;
> [...]
> +    # Static builds use older `ghc94` because:
> +    # * Originally because GHC 9.6 rts could not be built statically with hadrian.
> +    #   That was fixed in https://github.com/NixOS/nixpkgs/pull/317175
> +    # * It now needs to be checked whether `ghc96` can be used.
> +    #
> +    # For the ugprade to `ghc98`, consider:
> +    # * "GHC 9.8 TemplateHaskell doesn't work in pkgsStatic"
> +    #   https://github.com/NixOS/nixpkgs/issues/275304

I confirmed that we are now running into #275304 for both 9.6 and 9.8.

So maybe like this:

```suggestion
    #
    # For the ugprade to `ghc96` or `ghc98`, consider:
    # * "GHC 9.8 TemplateHaskell doesn't work in pkgsStatic"
    #   https://github.com/NixOS/nixpkgs/issues/275304
    # This also applies to GHC 9.6.
```
