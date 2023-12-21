From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 21:50:38 +0000
Message-ID: <274591.rc1434540723@nixpkgs.nixlore.dev>
In-Reply-To: <274591.patch.e130ee33a11a@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.patch.e130ee33a11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434540723
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh b/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh
> @@ -0,0 +1,66 @@
> [...]
> +set -euo pipefail
> +
> +cleanup_commands=()
> +cleanup() {
> +    echo -n >&2 "Cleaning up.. "
> +    # Run all cleanup commands in inverse order
> +    for (( i=${#cleanup_commands[@]}-1; i>=0; i-- )); do
> +        eval "${cleanup_commands[i]}"

This poses a lot of danger. Are there actually any commands which need to be `eval`ed here? The ones below all seem to refer to variables which are already in scope, so we could just do

```
cleanup_commands+=("git worktree remove --force '$tmp/merged'")
```

and then

```
"${cleanup_commands[i]}"
```

in this line.
