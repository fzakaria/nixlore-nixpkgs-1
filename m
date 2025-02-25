From: "th7nder" <th7nder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: warn about cross-compile only with non-default
Date: Tue, 25 Feb 2025 10:37:51 +0000
Message-ID: <379593.rc1969505655@nixpkgs.nixlore.dev>
In-Reply-To: <379593.rc1958780782@nixpkgs.nixlore.dev>
References: <379593@nixpkgs.nixlore.dev> <379593.rc1958780782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379593#discussion_r1969505655
X-GitHub-Login: th7nder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -1,15 +1,24 @@
> [...]
>      case "$p" in
> -    -target | --target=*)
> +    -target)
>          needsTarget=false
> -
> -        echo "Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
> +        targetValue=$2
> +        shift 2

That's a good catch. I'm using "${params[@]}" copy anyways, I shouldn't be using positional parameters in there. I'll fix that.
