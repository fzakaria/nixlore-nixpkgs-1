From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 20 Nov 2024 08:47:56 +0000
Message-ID: <355053.rc1849863680@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.aef15357994b@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.aef15357994b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1849863680
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -174,6 +210,28 @@ in
>      };
>    } ./yarn-config-hook.sh;
>  
> +  yarnBerry3ConfigHook = makeSetupHook {

Personally I like how in `pnpm` they put all their hooks under the package itself (e.g. `pnpm_9.configHook`).

This way you can just:
```nix
let
  yarn = yarn-berry_3;
in
{
  yarnOfflineCache = yarn.fetchDeps { ... };
  nativeBuildInputs = [ yarn yarn.configHook ];
}
```

Just an observation, not necessarily a blocker.
