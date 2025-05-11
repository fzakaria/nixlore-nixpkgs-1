From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: allow running jobs locally
Date: Sun, 11 May 2025 08:59:46 +0000
Message-ID: <404466.rc2083458837@nixpkgs.nixlore.dev>
In-Reply-To: <404466.patch.a553ef2950e1@nixpkgs.nixlore.dev>
References: <404466@nixpkgs.nixlore.dev> <404466.patch.a553ef2950e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404466#discussion_r2083458837
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/parse.nix b/ci/parse.nix
> @@ -0,0 +1,45 @@
> [...]
> +    export NIX_STATE_DIR=$TMPDIR/state
> +
> +    cd "${nixpkgs}"
> +
> +    # Passes all files to nix-instantiate at once with -X.
> +    # Much faster, but will only show first error.
> +    parse-all() {
> +      fd -t file -e nix -X nix-instantiate --parse >/dev/null 2>/dev/null

Does fd run programs in parallel? Otherwise xargs -P should be preferred.
