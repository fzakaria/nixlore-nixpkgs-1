From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Mon, 05 Aug 2024 22:55:05 +0000
Message-ID: <331560.rc1704702185@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1704697352@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1704697352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1704702185
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -994,14 +1042,11 @@ substituteInPlace() {
> [...]
> +    # Export some local variables for the `awk` below so some substitutions (such as name)
> +    # don't have to be in the env attrset when `__structuredAttrs` is enabled.
>      export system pname name version
>      while IFS='' read -r varName; do
> -        if (( "${NIX_DEBUG:-0}" >= 1 )); then
> -            printf "@%s@ -> %q\n" "${varName}" "${!varName}" >&2
> -        fi
> +        nixWarnLog "@${varName}@" "->" "${!varName}"

Yeah, I kept it due to the previous code. None of the logging under NIX_DEBUG looks like it's tuned for levels, and this one in particular isn't.
