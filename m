From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Wed, 08 Jan 2025 08:31:59 +0000
Message-ID: <371337.rc1906747287@nixpkgs.nixlore.dev>
In-Reply-To: <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1906747287
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -34,18 +34,20 @@ echo "testBuildFailure: Original builder produced exit code: $r"
> [...]
> -    else
> -        echo "$outputs"
> -    fi
> -}
> +# NOTE: This MUST be done after the original builder has finished!
> +#       Otherwise we could pollute its environment.
> +if [ -e "${NIX_ATTRS_SH_FILE:-}" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi
> +source "$stdenv/setup"

For now, could we copy the functionality we need?

Later, we could refactor `setup.sh` so that it is constructed at evaluation time with `builtins.toFile`. This also allows us to strip comments, so that we can improve those without mass rebuilds.
