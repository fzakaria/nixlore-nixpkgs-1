From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 19:58:27 +0000
Message-ID: <370456.rc1902120745@nixpkgs.nixlore.dev>
In-Reply-To: <370456.rc1902119522@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev> <370456.rc1902119522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#discussion_r1902120745
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/process-reviewers.sh b/ci/request-reviews/process-reviewers.sh
> @@ -0,0 +1,65 @@
> [...]
> +done < "$tmp/already-reviewed-by"
> +
> +for user in "${!users[@]}"; do
> +    if ! gh api \
> +        -H "Accept: application/vnd.github+json" \
> +        -H "X-GitHub-Api-Version: 2022-11-28" \
> +        "/repos/$baseRepo/collaborators/$user" >&2; then
> +        log "User $user is not a repository collaborator, probably missed the automated invite to the maintainers team (see <https://github.com/NixOS/nixpkgs/issues/234293>), ignoring"

Those are different things and it’s specifically repository access that matters here. You can be part of the voters team but not the Nixpkgs maintainers team and it would break before.
