From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Thu, 23 Oct 2025 11:46:27 +0000
Message-ID: <371092.rc2454849430@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2401287986@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2401287986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2454849430
X-GitHub-Login: lzcunt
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

I thought it would be out of scope for this PR to reconfigure every (patched) build of GCC, so I've only made it reconfigure when withoutTargetLibc to specifically fix the libstdcxx link tests issue (which wasn't encountered before mlibc because withoutTargetLibc happens to be `langCC = false;` except when the target is mlibc). Ideally any gcc with a patched build system would be reconfigured but that would potentially affect lots of other stuff I wouldn't be able to test easily. I originally had `isMlibc && withoutTargetLibc` there but this could affect other platforms too (LLVM libc comes to mind, as that is also written in C++)

It's entirely a coincidence that nixpkgs didn't encounter any issue regarding this before (e.g. if langCC was enabled when withoutTargetLibc and a patch that touches the build system was applied it would be encountered)
