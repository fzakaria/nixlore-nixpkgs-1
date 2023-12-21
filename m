From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 22:36:38 +0000
Message-ID: <274591.rc1434565234@nixpkgs.nixlore.dev>
In-Reply-To: <274591.rc1434540723@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.rc1434540723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434565234
X-GitHub-Login: infinisil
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

Are you thinking of something like this?
```bash
touch foo
echo "rm foo" >> "$tmp/cleanup_commands"

source "$tmp/cleanup_commands"
```

That sounds just like the `eval` approach, just with one more level of indirection.

---

Is there really a safety risk with `eval` here? It seems fine to me.
