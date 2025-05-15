From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 06:19:44 +0000
Message-ID: <406825.rc2090363871@nixpkgs.nixlore.dev>
In-Reply-To: <406825.r2842398039@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.r2842398039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090363871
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

Let me rephrase my question from https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088154707:

Can you give an example that would not be caught by the current default implementation (hydraEmulation = false), but would break hydra? Why is it that we would technically need to re-run eval in hydra mode?

If there is no strong argument for why that is needed, then I'm tempted to just remove that hydraEvaluation mode and default to always do what we do by default anyway. Imho, there is much value in reducing complexity for those checks, because the whole eval topic is already hard to grasp anyway. At least for me.
