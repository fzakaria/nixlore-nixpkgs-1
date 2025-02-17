From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: warn about cross-compile only with non-default
Date: Mon, 17 Feb 2025 21:19:42 +0000
Message-ID: <379593.rc1958781176@nixpkgs.nixlore.dev>
In-Reply-To: <379593.patch.47131bd1f1c4@nixpkgs.nixlore.dev>
References: <379593@nixpkgs.nixlore.dev> <379593.patch.47131bd1f1c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379593#discussion_r1958781176
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -1,15 +1,24 @@
> [...]
> +        needsTarget=false
> +        targetValue="${p#*=}"
>          ;;
>      esac
>  done
>  
> +if ! $needsTarget && [[ "$targetValue" != "@defaultTarget@" ]]; then
> +    echo "Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2

It might be nice to print `$targetValue` now that we know what it is, to aid debugging.
