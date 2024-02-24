From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Sat, 24 Feb 2024 13:31:00 +0000
Message-ID: <290081.rc1501466125@nixpkgs.nixlore.dev>
In-Reply-To: <290081.patch.ff372db9b4e4@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev> <290081.patch.ff372db9b4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1501466125
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -50,6 +50,42 @@ getAllOutputNames() {
> [...]
> +        # Join lines onto one with literal \n characters unless NIX_DEBUG >= 2.
> +        local exprToOutput
> +        if (( "${NIX_DEBUG:-0}" >= 2 )); then
> +            exprToOutput="$hookExpr"
> +        else
> +            while IFS= read -r hookExprLine; do
> +                # These lines often have indentation,
> +                # so let's removing leading whitespace.

```suggestion
                # so let's remove leading whitespace.
```
