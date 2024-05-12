From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: log hooks as they run (take II)
Date: Sun, 12 May 2024 22:40:37 +0000
Message-ID: <310387.rc1597728145@nixpkgs.nixlore.dev>
In-Reply-To: <310387.patch.7acc35660635@nixpkgs.nixlore.dev>
References: <310387@nixpkgs.nixlore.dev> <310387.patch.7acc35660635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310387#discussion_r1597728145
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -47,10 +47,65 @@ getAllOutputNames() {
> [...]
> +        elif [[ "$hookExpr" != "_callImplicitHook"* ]]; then
> +            # Here we have a string hook to eval.
> +            # Join lines onto one with literal \n characters unless NIX_DEBUG >= 2.
> +            local exprToOutput
> +            if (( "${NIX_DEBUG:-0}" >= 2)); then
> +                exprToOutput="$hookExpr"
> +            else
> +                while IFS= read -r hookExprLine; do

Nit: add `local hookExprLine`.
