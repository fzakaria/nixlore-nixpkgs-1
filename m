From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 20 Nov 2024 13:00:17 +0000
Message-ID: <355053.rc1850277179@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1849863680@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1849863680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1850277179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -174,6 +210,28 @@ in
>      };
>    } ./yarn-config-hook.sh;
>  
> +  yarnBerry3ConfigHook = makeSetupHook {

> With your suggestion, it will mean a refactor of all packages using `yarn` to now use `yarn.fetchYarnDeps`.

Small correction: `yarn.fetchDeps` :).

> This can of course be done, but IMHO would be too much for this PR. Lets keep it in mind and maybe do this refactor in a separate PR or tracking issue. This is what @doronbehar suggested for the long-term ecosystem for the `src` argument ([#355053 (comment)](https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1847179151))

Furthermore, this suggestion can ease the refactoring: We could make `yarn.fetchDeps` get the new signature with `src`, and simply make `fetchYarnDeps` throw a message like `fetchYarnDeps is deprecated in favor of yarn.fetchDeps which accepts an src argument instead of yarnLock argument`. This would allow us to not make the effort of making the same function compatible with both signatures.
