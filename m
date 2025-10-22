From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Wed, 22 Oct 2025 14:11:09 +0000
Message-ID: <371092.rc2452243723@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2401287986@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2401287986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2452243723
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -54,6 +54,18 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
> [...]
> ++ lib.optionalString withoutTargetLibc ''
> +  for i in */configure.ac; do
> +    pushd "$(dirname "$i")"
> +    echo "Running autoreconf in $PWD"
> +    autoconf -f
> +    popd
> +  done
> +''

So we have some patch to the build system, but only when withoutTargetLibc?
