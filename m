From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm: use ghc96
Date: Mon, 08 Jan 2024 10:51:46 +0000
Message-ID: <277326.rc1444441905@nixpkgs.nixlore.dev>
In-Reply-To: <277326.rc1444429579@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev> <277326.rc1444429579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326#discussion_r1444441905
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
> @@ -11,8 +11,8 @@ mkDerivation {
>    version = "0.19.1";
>    src = fetchgit {
>      url = "https://github.com/elm/compiler";
> -    sha256 = "1rdg3xp3js9xadclk3cdypkscm5wahgsfmm4ldcw3xswzhw6ri8w";
> -    rev = "c9aefb6230f5e0bda03205ab0499f6e4af924495";
> +    sha256 = "1h9jhwlv1pqqna5s09vd72arwhhjn0dlhv0w9xx5771x0xryxxg8";
> +    rev = "2f6dd29258e880dbb7effd57a829a0470d8da48b";

thanks @lydell I will look further into this. For nixpkgs we really want to switch to ghc9 because for old GHC8 we never really had a compiler and correct dependency versions to build with so we always compiled in jail-braked version (removing version constraints) for very long time which now case problems. Nixpkgs distribution was different from the official binaries for a very long time because of this jail break but perhaps it would make sense to get it as close as possible to official one.
