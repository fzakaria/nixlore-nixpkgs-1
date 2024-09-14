From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: split output
Date: Sat, 14 Sep 2024 12:51:49 +0000
Message-ID: <334825.rc1759731751@nixpkgs.nixlore.dev>
In-Reply-To: <334825.patch.9e1032c3fede@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev> <334825.patch.9e1032c3fede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825#discussion_r1759731751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
> @@ -30,27 +31,58 @@ stdenv.mkDerivation rec {
> [...]
>  
>    enableParallelBuilding = true;
>  
> +  # split output to minimize dependencies on dynamic linking.
> +  # tcmalloc_minimal goes into a dedicated output to further minimize
> +  # the runtime dependencies of applications that just use tcmalloc
> +  # as an allocator, without the profiling.
> +  outputs = [

outputs are usually placed near the beginning of the package definition, like after version
