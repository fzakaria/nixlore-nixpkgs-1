From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/haskell: unify pkg set update into single commit
Date: Mon, 07 Jul 2025 21:22:24 +0000
Message-ID: <423221.rc2191030964@nixpkgs.nixlore.dev>
In-Reply-To: <423221.patch.b6e8057a4d18@nixpkgs.nixlore.dev>
References: <423221@nixpkgs.nixlore.dev> <423221.patch.b6e8057a4d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423221#discussion_r2191030964
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/update-package-set.sh b/maintainers/scripts/haskell/update-package-set.sh
> @@ -0,0 +1,53 @@
> [...]
> +
> +# Prefer Stackage version diff in the commit header, fall back to Hackage
> +if [[ -n "$stackage_diff" ]]; then
> +  commit_message="haskellPackages: stackage $stackage_diff"
> +  if [[ -n "$hackage_diff" ]]; then
> +    commit_message="$commit_message"'
> +
> +all-cabal-hashes: '"$hackage_diff"

Oh, boy. Took me a while to grok this syntax … 😆
