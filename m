From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Tue, 05 Dec 2023 05:57:56 +0000
Message-ID: <268097.rc1414916763@nixpkgs.nixlore.dev>
In-Reply-To: <268097.rc1414895336@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev> <268097.rc1414895336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#discussion_r1414916763
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15820,11 +15825,22 @@ with pkgs;
> [...]
> +    if (pkg.stdenv.cc.cc.isGNU or false && lib.versionAtLeast pkg.stdenv.cc.cc.version "13.0")
> +    then pkg.overrideAttrs(previousAttrs: previousAttrs // {
> +      env = previousAttrs.env or {} // {
> +        NIX_CFLAGS_COMPILE = (previousAttrs.env.NIX_CFLAGS_COMPILE or "") + " -w";
> +      };
> +    })
> +    else pkg;
> +

> Can we select just those relevant to gcc 12->13?

I don't know of a guaranteed list of those.

On a more philosophical level, I really wonder what is the point of distributions (rather than upstream developers) enabling compiler warnings.  Does anybody really expect package maintainers (rather than upstream authors) to fix compiler warnings?  Or even *do* anything about them except disable them?

This is actually a serious question.  I sort of feel like we're building with `-Werror` due to momentum and nobody has ever sat down and given serious thought to *why* we do it.  Since it broke *so much stuff* during this upgrade I think it might be a good time to talk about it.

Obviously upstream developers should be building with `-Werror`.  I'm talking about distributions here.
