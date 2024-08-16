From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: split output
Date: Fri, 16 Aug 2024 12:01:39 +0000
Message-ID: <334825.rc1719753318@nixpkgs.nixlore.dev>
In-Reply-To: <334825.patch.9e1032c3fede@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev> <334825.patch.9e1032c3fede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825#discussion_r1719753318
X-GitHub-Login: tobim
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

I'm not sure splitting `dev` and `static` provides additional value over putting archives into `dev`.
