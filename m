From: "TheGiraffe3" <TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Wed, 20 Nov 2024 08:31:10 +0000
Message-ID: <356023.rc1849839620@nixpkgs.nixlore.dev>
In-Reply-To: <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1849839620
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -0,0 +1,19 @@
> [...]
> +  --max-jobs 4
> +  --cores 2
> +  --arg chunkSize 10000
> +```
> +
> +- `--max-jobs`: The maximum number of derivations to run at the same time. Only each [supported system](../supportedSystems.nix) gets a separate derivation, so it doesn't make sense to set this higher than that number.
> +- `--cores`: The number of cores to use for each job. Recommended to set this to the amount of cores on your system divided by `--max-jobs`.
> +- `chunkSize`: The number of attributes that are evaluated simultaneously on a single core. Lowering this decreases memory usage at the cost of increased evaluation time. If this it too high, there won't be enough chunks to process them in parallel, also increasing evaluation time.

```suggestion
- `chunkSize`: The number of attributes that are evaluated simultaneously on a single core. Lowering this decreases memory usage at the cost of increased evaluation time. If this is too high, there won't be enough chunks to process them in parallel, and will also increase evaluation time.
```
