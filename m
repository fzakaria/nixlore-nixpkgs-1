From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 17 Jan 2025 18:55:26 +0000
Message-ID: <336261.rc1920622111@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1920622111
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/get-reviewers.sh b/ci/request-reviews/get-reviewers.sh
> @@ -0,0 +1,87 @@
> [...]
> +headRef=$3
> +ownersFile=$4
> +prAuthor=$5
> +
> +tmp=$(mktemp -d)
> +trap 'rm -rf "$tmp"' exit
> +
> +git -C "$gitRepo" diff --name-only --merge-base "$baseRef" "$headRef" > "$tmp/touched-files"

This is not sound and apparently behaves differently to plain `git merge-base`, e.g. `git diff --name-only --merge-base origin/staging origin/haskell-updates` fails while you can compute `git merge-base origin/staging origin/haskell-updates`.

As a result, codeowners is currently send me an email on push as a service on haskell-updates.
