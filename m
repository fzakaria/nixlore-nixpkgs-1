From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 11:26:31 +0000
Message-ID: <400649.rc2058161890@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2058161890
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-wrapper/default.nix b/pkgs/test/make-wrapper/default.nix
> @@ -46,6 +46,25 @@ let
> [...]
> +        for i in ${cmd}; do
> +          if [[ $i =~ ^test- ]]; then
> +            cat $(which $i)
> +          fi
> +        done
> +        exit 1
> +      fi
> +    '';

This is a lot of duplication and is incorrect anyway (the assignment to `output` and the equality check ignore whitespace).

Instead I suggest to replace the `wrappedBinaryArgs` script with `printf '%s\n' "$@"` and define `mkArgTest cmd toExpect` as `mkTest cmd (lib.concatLines toExpect)`. (This still ignores newlines but that seems like a reasonable compromise as we're not testing for that.)

The implementation of `mkTest` also needs to be fixed (use `escapeShellArg` instead of interpolating into single quotes).
