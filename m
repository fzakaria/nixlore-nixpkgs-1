From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: log hooks as they run (take II)
Date: Sat, 11 May 2024 20:10:25 +0000
Message-ID: <310387.rc1597501384@nixpkgs.nixlore.dev>
In-Reply-To: <310387.rc1597491997@nixpkgs.nixlore.dev>
References: <310387@nixpkgs.nixlore.dev> <310387.rc1597491997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310387#discussion_r1597501384
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -47,9 +47,59 @@ getAllOutputNames() {
> [...]
> +            done <<< "$hookExpr"
> +
> +            # And then remove the final, unnecessary, \n
> +            exprToOutput="${exprToOutput%%\\n }"
> +        fi
> +        nixLog "evaling '$hookKind' string hook '$exprToOutput'"
> +    fi
> +}

Good idea! No need to perform all that work for nothing
