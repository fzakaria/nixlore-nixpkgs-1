From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 20 Nov 2024 12:35:06 +0000
Message-ID: <355053.rc1850242675@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1849863680@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1849863680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1850242675
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -174,6 +210,28 @@ in
>      };
>    } ./yarn-config-hook.sh;
>  
> +  yarnBerry3ConfigHook = makeSetupHook {

I like this idea. However this would mean a major refactoring of how the `yarn` system works. Right now, you can just use `fetchYarnDeps`. With your suggestion, it will mean a refactor of all packages using `yarn` to now use `yarn.fetchYarnDeps`. 
This can of course be done, but IMHO would be too much for this PR. Lets keep it in mind and maybe do this refactor in a separate PR or tracking issue. This is what @doronbehar suggested for the long-term ecosystem for the `src` argument (https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1847179151)
