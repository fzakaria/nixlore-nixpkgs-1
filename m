From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 03 Jul 2024 09:13:00 +0000
Message-ID: <272380.rc1663852473@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1663852473
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,152 @@
> [...]
> +# this is relevant for downstream users
> +, bwrapFlags ? "--ro-bind \"$PWD\" \"$PWD\""
> +# run before fetching the dependencies (in sandbox)
> +, preBuild ? ""
> +# the gradle commands for fetching the necessary dependencies
> +, script ? "gradle nixDownloadDeps"
> +# run after fetching the dependencies (in sandbox)
> +, postBuild ? ""

would it maybe be better to make `preBuild`, `script`, `postBuild` an actual phase like `gradleUpdatePhase` or `gradleUpdateDepsPhase` or `gradleFetchDepsPhase` or `gradleFetchPhase`?

It would make overriding easier, and `preBuild` would turn from a magical argument (it's distinct from the derivation's `preBuild`, which is called in the update script as well) into a proper `preGradleUpdate` hook, but it may be weird that the phase is never used when actually building the package.

Alternatively, I can simply rename `preBuild` to `preGradleUpdate`, `script` to `gradleUpdateTask` and `gradleUpdatePhase`, `postBuild` to `postGradleUpdate`, export them in `gradle-commands.sh`, and run them via `genericBuild`
