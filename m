From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Mon, 13 Nov 2023 00:33:12 +0000
Message-ID: <266937.rc1390520107@nixpkgs.nixlore.dev>
In-Reply-To: <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev> <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#discussion_r1390520107
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
> @@ -57,117 +32,47 @@ jobs:
> [...]
> -          echo "channel=$channel" >> "$GITHUB_ENV"
> +          # Please don't put any logic here.  To ensure local
> +          # reproducibility, this file should only print diagnostics
> +          # (`env`, `set -x`) and execute scripts found elsewhere in
> +          # nixpkgs.
> +          env
> +          set -x
> +          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-channel-for-dependencies.sh

It's not great how there's all of these separate files. The main reason these steps are split up so that it's easier to see where time is spent (e.g. see https://github.com/NixOS/nixpkgs/actions/runs/6844035438/job/18607346212). But that's not very important, I'd rather have this and all steps after as a single script.

Also we shouldn't make `env` necessary. If we have a script to reproduce it locally, the script shouldn't depend on GitHub-specific variables.

I also don't think `set -x` is necessary, the code is very verbose and already prints everything useful.
