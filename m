From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Sat, 18 Jan 2025 11:23:51 +0000
Message-ID: <336261.rc1921047254@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1920622111@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1920622111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1921047254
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

Yes, sorry. E.g.: `git diff --name-only --merge-base df755a5e9c23fc1d9b5d801569e516889b28aec4 ea13a8bd5db362f54cce6a23178307217204e718` which should roughyl equate to [this run](https://github.com/NixOS/nixpkgs/actions/runs/12835006976/job/35793501215).
