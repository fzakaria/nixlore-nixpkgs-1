From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 21:53:32 +0000
Message-ID: <274591.rc1434542323@nixpkgs.nixlore.dev>
In-Reply-To: <274591.rc1434537104@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.rc1434537104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434542323
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh b/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh
> @@ -0,0 +1,66 @@
> +#!/usr/bin/env bash
> +# shellcheck disable=SC2016
> +
> +set -euo pipefail
> +
> +cleanup_commands=()
> +cleanup() {
> +    echo -n >&2 "Cleaning up.. "

I kind of don't like that idiom, because it leads to `>&2` being all over the place, whereas putting it in front makes them all be fairly aligned vertically. I guess I could declare a function like `debug() { echo >&2 "$@" }` to not have it all over the place.
