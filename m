From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:18:53 +0000
Message-ID: <335579.rc1721962770@nixpkgs.nixlore.dev>
In-Reply-To: <335579.patch.2bf6953f97d5@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.patch.2bf6953f97d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1721962770
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1308,38 +1308,92 @@ unpackPhase() {
> [...]
> +    local -i n
> +    local line lines
> +    for p in "${patchSets[@]}"; do
> +        if [[ -f $p/series ]]; then
> +            # We support a simple series file with a list of patches. Empty
> +            # lines and comments are ignored. Guards-like conditions (see
> +            # guards(1) from quilt) are explicitly forbidden to avoid breaking
> +            # changes if support is added in the future.

Stupid line breaking suggestions to avoid enjambment. 

```suggestion
            # We support a simple series file with a list of patches.
            # Empty lines and comments are ignored. Guards-like conditions
            # (see guards(1) from quilt) are explicitly forbidden
            # to avoid breaking changes if support is added in the future.
```
