From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: experiment with a hook based alternative to buildGoModule
Date: Mon, 04 Nov 2024 17:16:45 +0000
Message-ID: <353526.rc1828092238@nixpkgs.nixlore.dev>
In-Reply-To: <353526.patch.daec2ca2cde7@nixpkgs.nixlore.dev>
References: <353526@nixpkgs.nixlore.dev> <353526.patch.daec2ca2cde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353526#discussion_r1828092238
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/build-hook.sh b/pkgs/build-support/go/build-hook.sh
> @@ -0,0 +1,139 @@
> [...]
> +if [ -z "${dontGoBuild-}" ] && [ -z "${buildPhase-}" ]; then
> +  buildPhase=goBuildHook
> +fi
> +
> +
> +if [ -z "${dontGoCheck-}" ] && [ -z "${checkPhase-}" ]; then
> +  checkPhase=goCheckHook
> +fi

I guess the motivation of this PR is to increase composability, meaning constructing one call to `stdenv.mkDerivation` with functionalities provided by more than one build helpers, such as `buildGoModule` and `rustPlatform.buildRustPackage`.

Would it be more composable if we also add `goBuildHook` (with `runHook` removed, of course) to `preBuildHooks` or `postBuildHooks`?

Use case: one package, with its own `buildPhase`, wants to build some go stuff.

Here is my implementation of this idea for Rust: https://github.com/NixOS/nixpkgs/pull/334476.
