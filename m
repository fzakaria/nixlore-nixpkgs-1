From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgssglue: 0.4 -> 0.9; build from source
Date: Fri, 26 Jul 2024 08:42:05 +0000
Message-ID: <330095.rc1692716561@nixpkgs.nixlore.dev>
In-Reply-To: <330095.rc1692712935@nixpkgs.nixlore.dev>
References: <330095@nixpkgs.nixlore.dev> <330095.rc1692712935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330095#discussion_r1692716561
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
> @@ -1,14 +1,32 @@
> [...]
>  
> +  preConfigure = "./bootstrap";
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    libtool
> +  ];

Seems to fail:
```
configure.ac:13: installing 'build-aux/compile'
configure.ac:14: installing 'build-aux/config.guess'
configure.ac:14: installing 'build-aux/config.sub'
configure.ac:8: installing 'build-aux/install-sh'
configure.ac:8: installing 'build-aux/missing'
Makefile.am: error: required file './ChangeLog' not found
Makefile.am: installing './INSTALL'
src/Makefile.am: installing 'build-aux/depcomp'
parallel-tests: installing 'build-aux/test-driver'
autoreconf: error: automake failed with exit status: 1
```
