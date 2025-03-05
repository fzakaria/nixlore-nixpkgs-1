From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: fix place of rPackages.arrow comment
Date: Wed, 05 Mar 2025 12:24:44 +0000
Message-ID: <386803.rc1981303686@nixpkgs.nixlore.dev>
In-Reply-To: <386803.patch.b99e8d923b64@nixpkgs.nixlore.dev>
References: <386803@nixpkgs.nixlore.dev> <386803.patch.b99e8d923b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386803#discussion_r1981303686
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1039,6 +1030,15 @@ let
> [...]
> +    # rPackages.arrow that would be built from CRAN sources; therefore, to avoid
> +    # build failures and manual updates of the hash, we use the R source at
> +    # the GitHub release state of libarrow (arrow-cpp) in Nixpkgs. This may
> +    # not exactly represent the CRAN sources, but because patching of the
> +    # CRAN R package is mostly done to meet special CRAN build requirements,
> +    # this is a straightforward approach. Example where patching was necessary
> +    # -> arrow 14.0.0.2 on CRAN; was lagging behind libarrow release:
> +    #   https://github.com/apache/arrow/issues/39698 )

```suggestion
    # it can happen that the major version of arrow-cpp is ahead of the
    # rPackages.arrow that would be built from CRAN sources; therefore, to avoid
    # build failures and manual updates of the hash, we use the R source at
    # the GitHub release state of libarrow (arrow-cpp) in Nixpkgs. This may
    # not exactly represent the CRAN sources, but because patching of the
    # CRAN R package is mostly done to meet special CRAN build requirements,
    # this is a straightforward approach. Example where patching was necessary
    # -> arrow 14.0.0.2 on CRAN; was lagging behind libarrow release:
    #   https://github.com/apache/arrow/issues/39698 )
    arrow = old.arrow.overrideAttrs (attrs: {
```
