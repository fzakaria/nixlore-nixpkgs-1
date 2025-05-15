From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 15:50:04 +0000
Message-ID: <406825.rc2091503628@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090363871@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090363871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091503628
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -8,14 +8,19 @@ nix-build ci -A eval.full \
> [...]
> +  --arg hydraEmulation true
>  ```
>  
>  - `--max-jobs`: The maximum number of derivations to run at the same time. Only each [supported system](../supportedSystems.json) gets a separate derivation, so it doesn't make sense to set this higher than that number.
>  - `--cores`: The number of cores to use for each job. Recommended to set this to the amount of cores on your system divided by `--max-jobs`.
>  - `chunkSize`: The number of attributes that are evaluated simultaneously on a single core. Lowering this decreases memory usage at the cost of increased evaluation time. If this is too high, there won't be enough chunks to process them in parallel, and will also increase evaluation time.
>  - `evalSystems`: The set of systems for which `nixpkgs` should be evaluated. Defaults to the four official platforms (`x86_64-linux`, `aarch64-linux`, `x86_64-darwin` and `aarch64-darwin`).
> +- `hydraEmulation`: If `true`, the eval will behave as if it is on Hydra. If `false` (the default), the eval will inherit the same evaluation properties as the release checks run in CI. In order to be 100% sure that a change doesn't break something, you'll need to eval twice for both `hydraEmulation` values (though most of the time, the default mode will suffice).

I meant to imply: "I agree, not a strong reason, and I'm in favor of removing it from this PR".

Possibly keeping it in a follow-up PR? Then it could be tested with and if there is in fact a scenario where this becomes relevant, then we can add it. But I dislike adding a very expensive tool / check without us knowing whether it will actually find any real problems.
