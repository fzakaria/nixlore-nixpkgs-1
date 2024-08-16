From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: split output
Date: Fri, 16 Aug 2024 12:24:05 +0000
Message-ID: <334825.rc1719774705@nixpkgs.nixlore.dev>
In-Reply-To: <334825.rc1719753318@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev> <334825.rc1719753318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825#discussion_r1719774705
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
> @@ -51,6 +51,26 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # split output to minimize dependencies on dynamic linking.
> +  # tcmalloc_minimal goes into a dedicated output to further minimize
> +  # the runtime dependencies of applications that just use tcmalloc
> +  # as an allocator, without the profiling.
> +  outputs = [ "out" "dev" "tcmalloc_minimal" "lib" "static" ];

It does. When NIX_LDFLAGS gets constructed in the stdenv hooks, there's a particular fixed order, where `dev` goes first in the list, before any of the propagated build outputs. This means that if the static archives are in `dev`, doing something like
```
gcc -o foo foo.c -ltcmalloc
```
will attempt to link against the static library, even though the shared libraries are also in the `NIX_LDFLAGS`. The shared libraries are simply not considered because the linker checks the directories one by one for a match.

By putting the static archives into their own output, and making sure this output goes last in the propagated build outputs, we can be sure that the cc wrappers will pick up on the shared libraries first.

I don't think this is as much an issue when a proper build system like cmake (or anything pkgconfig based) is used, but since we also want easy development shells I think it makes sense to split it up like this.
