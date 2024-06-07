From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixDarwinDylibNames: fix error message output
Date: Fri, 07 Jun 2024 10:06:16 +0000
Message-ID: <273850.rc1630978503@nixpkgs.nixlore.dev>
In-Reply-To: <273850.rc1630972380@nixpkgs.nixlore.dev>
References: <273850@nixpkgs.nixlore.dev> <273850.rc1630972380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273850#discussion_r1630978503
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
> @@ -23,10 +23,13 @@ fixDarwinDylibNames() {
> [...]
>          if [ -L "$fn" ]; then continue; fi
>          echo "$fn: fixing dylib"
> +        set +e
>          int_out=$(@targetPrefix@install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
>          result=$?
> +        set -e
>          if [ "$result" -ne 0 ] &&
> -            ! grep "shared library stub file and can't be changed" <<< "$out"

It is a mistake, as also addressed in #267213. Although without `set +e` the build will stop at the `install_name_tool` line on failure and won't even reach the grep here.
