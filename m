From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Sun, 17 Nov 2024 03:09:50 +0000
Message-ID: <355053.rc1845279466@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1845240298@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1845240298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1845279466
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -132,22 +135,49 @@ in
> [...]
> +            buildPhase =
> +              ''
> +                runHook preBuild
> +
> +                mkdir -p $out
> +              ''
> +              + lib.optionalString (yarnVersion > 1) ''
> +                yarn install --immutable --mode skip-build

Platform specific dependencies should be made reproducible by explicitly setting `supportedArchitectures`. Your point about Yarn breaking how they fetch deps may be valid depending on the upstream stability guarantees. Explicitly picking the version of yarn somewhat mitigates that issue, but it's no guarantee yes. This is the same path taken in `pnpm.fetchDeps` #290715
