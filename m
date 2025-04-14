From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Mon, 14 Apr 2025 08:08:25 +0000
Message-ID: <394797.rc2041629787@nixpkgs.nixlore.dev>
In-Reply-To: <394797.patch.0173b1209900@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev> <394797.patch.0173b1209900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#discussion_r2041629787
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-maintainer-pings-between.sh b/maintainers/scripts/get-maintainer-pings-between.sh
> @@ -0,0 +1,78 @@
> [...]
> +rev1="$(git -C "$repo" rev-parse "$1")"
> +rev2="$(git -C "$repo" rev-parse "$2")"
> +
> +echo "Touched files:" >&2
> +git -C "$repo" diff --name-only "$rev1" "$rev2" \
> +    | jq --raw-input --slurp 'split("\n")[:-1]' | tee "$TMPDIR/touched-files.json" >&2
> +
> +# Runs an eval in the given worktree, outputting the path to $TMPDIR/$1.path.

Probably the latter part of this comment is now inaccurate.
