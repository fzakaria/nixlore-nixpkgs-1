From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Tue, 02 Jul 2024 20:55:49 +0000
Message-ID: <323869.rc1663160589@nixpkgs.nixlore.dev>
In-Reply-To: <323869.patch.fc590fdd053b@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev> <323869.patch.fc590fdd053b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#discussion_r1663160589
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -2,7 +2,11 @@ needsTarget=true
>  
>  for p in "${params[@]}"; do
>      case "$p" in
> -    -target | --target=*) needsTarget=false ;;
> +    -target | --target=*)
> +        needsTarget=false
> +
> +        echo "Warning: supplying the --target argument to a nix-wrapped compiler probably won't work correctly - cc-wrapper is not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2

Could we soften this a little bit?  I think we'll come up with a way to make it work, at least for use cases we care about, so maybe we could emphasize that _currently_ it might not work correctly?
