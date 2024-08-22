From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: split output
Date: Thu, 22 Aug 2024 17:47:15 +0000
Message-ID: <334825.rc1727570070@nixpkgs.nixlore.dev>
In-Reply-To: <334825.rc1719753318@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev> <334825.rc1719753318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825#discussion_r1727570070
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

The ordering is happening here: https://github.com/NixOS/nixpkgs/blob/3a3585194796fd431880776dbe313252d1070378/pkgs/build-support/setup-hooks/multiple-outputs.sh#L183
The `dev` output is set up to propagate the other propagatedBuildOutputs. That fixes the order of `dev` relative to the others.
