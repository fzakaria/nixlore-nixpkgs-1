From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Sat, 23 Nov 2024 22:30:38 +0000
Message-ID: <355053.rc1855280873@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1854706184@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1854706184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1855280873
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -132,22 +138,61 @@ in
> [...]
>  
> +            buildPhase =
> +              ''
> +                runHook preBuild
> +
> +                mkdir -p $out
> +              ''
> +              + lib.optionalString (yarnVersion > 1) ''

> Can we add a diagnostic that attempts to detect whether the `yarnVersion` is correct?

If I understand correctly the current state of things, such a check wouldn't make a real difference, as setting `yarnVersion` should make the `fetchYarnDeps` function use already a certain `yarn` derivation in the `nativeBuildInputs`.. So is it meant to simply check [this logic](https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1836939084)?
