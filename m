From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: log hooks as they run (take II)
Date: Sat, 11 May 2024 18:46:07 +0000
Message-ID: <310387.rc1597491997@nixpkgs.nixlore.dev>
In-Reply-To: <310387.patch.7acc35660635@nixpkgs.nixlore.dev>
References: <310387@nixpkgs.nixlore.dev> <310387.patch.7acc35660635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310387#discussion_r1597491997
X-GitHub-Login: philiptaron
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

Since this function only calls through to `nixLog`, which is a no-op when `NIX_LOG_FD` does not exist, consider putting it in the same if branch.
