From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Tue, 08 Oct 2024 20:43:59 +0000
Message-ID: <336261.rc1792485118@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1790528169@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1790528169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1792485118
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/verify-base-branch.sh b/ci/request-reviews/verify-base-branch.sh
> @@ -0,0 +1,97 @@
> [...]
> +readarray -t devBranchPatterns < "$SCRIPT_DIR/devBranches.txt"
> +git -C "$localRepo" branch --list --format "%(refname:short)" "${devBranchPatterns[@]}" > "$tmp/dev-branches"
> +readarray -t devBranches < "$tmp/dev-branches"
> +
> +if [[ "$baseRepo" == "$prRepo" ]] && elementIn "$prBranch" "${devBranches[@]}"; then
> +    log "This PR merges $prBranch into $baseBranch, no commit check necessary"
> +    exit 0
> +fi

Turns out it's a bit more complicated than that, because there's three different scenarios:
- Dev branch merge: Succeed but don't ping
- Wrong base branch: Fail and don't ping
- Normal: Succeed and ping

And the script would need more changes to deal with this, so I'd rather keep this out of this PR to minimise further changes.
