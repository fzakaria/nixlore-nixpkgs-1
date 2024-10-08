From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Tue, 08 Oct 2024 00:33:05 +0000
Message-ID: <336261.rc1791034805@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1790528169@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1790528169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1791034805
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

Nah it doesn't because this is only the sub-script that checks whether the base branch is correct. It still requests reviews right now, but it could easily be changed by just flipping that 0 to a 1!
