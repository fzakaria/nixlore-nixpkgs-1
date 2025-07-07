From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/haskell: unify pkg set update into single commit
Date: Mon, 07 Jul 2025 14:45:14 +0000
Message-ID: <423221.rc2190310890@nixpkgs.nixlore.dev>
In-Reply-To: <423221.rc2190288997@nixpkgs.nixlore.dev>
References: <423221@nixpkgs.nixlore.dev> <423221.rc2190288997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423221#discussion_r2190310890
X-GitHub-Login: sternenseemann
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

Makes sense, but all scripts currently assume this, so I'd do this in a follow up change at some point.
