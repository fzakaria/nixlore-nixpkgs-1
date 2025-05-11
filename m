From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: allow running jobs locally
Date: Sun, 11 May 2025 09:25:47 +0000
Message-ID: <404466.rc2083464935@nixpkgs.nixlore.dev>
In-Reply-To: <404466.rc2083458837@nixpkgs.nixlore.dev>
References: <404466@nixpkgs.nixlore.dev> <404466.rc2083458837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404466#discussion_r2083464935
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

The for-each version just needs an -n1:

```
% time find . -type f -name '*.nix' | xargs -n1 -P $(nproc) nix-instantiate --parse >/dev/null
error: syntax error, unexpected '=', expecting end of file
       at /home/joerg/git/nixpkgs/flake.nix:4:15:
            3|
            4|   description = "A collection of packages for the Nix package manager";
             |               ^
            5|
uj
```
