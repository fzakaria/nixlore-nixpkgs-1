From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 25 Oct 2025 10:31:23 +0000
Message-ID: <371092.rc2462710621@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2401287986@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2401287986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2462710621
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

In general it's preferable to avoid conditionals, because it reduces the number of different configurations that might behave differently and break in future if they're not tested.  I'd rather see this done unconditionally for that reason.  It can be a separate PR we merge first if you don't want it to be part of this one.
