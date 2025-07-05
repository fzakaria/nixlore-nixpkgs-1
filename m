From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 10:29:59 +0000
Message-ID: <371092.rc2187076592@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187030626@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187030626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187076592
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -54,6 +54,22 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
> [...]
>  
> +# We need to reconfigure the build system for mlibc targets, mostly because
> +# libstdcxx tries running link tests (which we can't do without a libc when
> +# we're bootstrapping mlibc). This should probably only be required when
> +# withoutTargetLibc, however managarm's recipes do this for every gcc build.
> +# This should probably also be done for other targets when withoutTargetLibc,
> +# but no other target seems to have issues without doing this so might as well
> +# leave them untouched.

Yea I'm down to do this for everything when withoutTargetLibc but that would be a mass rebuild which I want to avoid in this PR.
