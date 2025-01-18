From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Sat, 18 Jan 2025 11:16:41 +0000
Message-ID: <336261.rc1921046407@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1920622111@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1920622111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1921046407
X-GitHub-Login: infinisil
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

Hmm I cannot reproduce a `git diff` failure with the current branch heads, can you give me specific commits that caused that or a link to a failed run?
