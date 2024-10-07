From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 16:19:41 +0000
Message-ID: <336261.rc1790528169@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1790528169
X-GitHub-Login: philiptaron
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

Spicy!
