From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/haskell: unify pkg set update into single commit
Date: Mon, 07 Jul 2025 14:35:33 +0000
Message-ID: <423221.rc2190288997@nixpkgs.nixlore.dev>
In-Reply-To: <423221.patch.b6e8057a4d18@nixpkgs.nixlore.dev>
References: <423221@nixpkgs.nixlore.dev> <423221.patch.b6e8057a4d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423221#discussion_r2190288997
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/update-package-set.sh b/maintainers/scripts/haskell/update-package-set.sh
> @@ -0,0 +1,53 @@
> [...]
> +if ! git diff --quiet -- "${filesToStage[@]}"; then
> +  echo -n "Please commit your changes to the following files before running $0: " >&2
> +  echo    "${filesToStage[@]}" >&2
> +  exit 100
> +fi
> +
> +stackage_diff="$(./maintainers/scripts/haskell/update-stackage.sh)"
> +hackage_diff="$(./maintainers/scripts/haskell/update-hackage.sh)"

This assumes the script is called from the repo root.

We can do something like this at the start of the script instead:

```
cd "$(dirname "${BASH_SOURCE[0]}")/../../.."
```

That should make it a bit more robust.
