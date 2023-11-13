From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Mon, 13 Nov 2023 00:48:38 +0000
Message-ID: <266937.rc1390525577@nixpkgs.nixlore.dev>
In-Reply-To: <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev> <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#discussion_r1390525577
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh
> @@ -0,0 +1,103 @@
> +#!/usr/bin/env bash
> +
> +set -e
> +# Usage: pkgs/test/nixpkgs-check-by-name/reproduce.sh <base SHA> <tooling SHA> <merged SHA>
> +
> +# TODO(amjoseph): allow omitting the final argument, since it is
> +# often a commit which exists only in github (and is difficult to
> +# `git fetch` from github before the PR is merged).

Ideally we'd have two scripts:
- `./reproduce.sh <tooling SHA> <base SHA> <merged SHA>`: Reproducible from the args as here (I'd order the args this way).
- `./reproduce-latest.sh <base branch name>`: Tests the current HEAD against the latest commit of the base branch name, effectively replicating what a new CI run should do if you committed and pushed the current code. This should first determine the arguments for `./reproduce.sh` and then call it.

Can you implement something like that?
