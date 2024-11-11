From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 21:06:37 +0000
Message-ID: <355053.rc1837200506@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836942540@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836942540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837200506
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -131,23 +134,68 @@ in
> [...]
> +                "ia32"
> +                "x64"
> +              ];
> +              libc = [
> +                "glibc"
> +                "musl"
> +              ];
> +            };

I like that it is behind a unified `fetchYarnDeps`. I first implemented a `fetchYarnDepsBerry` separate function but it 1. looks ugly, 2. doesn't follow the [POLS](https://de.wikipedia.org/wiki/Principle_of_Least_Surprise) 
Although `yarn` and `yarn-berry` are different, they are (IMHO) nicely separated by `yarnVersion`

The API (so, basically the CLI) is nicely hidden behind `fetchYarnDeps` and the new `yarnBerry3ConfigHook`. 

The question here is just, whether the `supportedArchitectures` will change in the future? 
Also, when I ran `nixpkgs-review` on this PR, it did not trigger any mass rebuilds, but only rebuilt a handful of packages. So I believe, even if `supportedArchitectures` would change, it will not trigger a mass rebuild for `v1` packages
