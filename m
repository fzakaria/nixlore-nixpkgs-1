From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: fix darwin linking issues
Date: Thu, 02 May 2024 11:21:56 +0000
Message-ID: <308504.rc1587471062@nixpkgs.nixlore.dev>
In-Reply-To: <308504.patch.e0b67e5e815d@nixpkgs.nixlore.dev>
References: <308504@nixpkgs.nixlore.dev> <308504.patch.e0b67e5e815d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308504#discussion_r1587471062
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -50,6 +59,30 @@
> [...]
> +  # Replace all references to @rpath with absolute paths and remove the rpaths.
> +  #
> +  # This is different from what the regular LLVM package does, which is to make
> +  # everything absolute from the start: however, that doesn't work for us because
> +  # we have `-DBUILD_SHARED_LIBS=ON`, meaning that many more things are
> +  # dynamically rather than statically linked. This includes TableGen, which then
> +  # fails to run halfway through the build because it tries to reference $lib when
> +  # it hasn't been populated yet.

A different way of solving this would to do what LLVM does for its tests and set DYLD_LIBRARY_PATH while building, but I don't know how to smuggle an environment variable through CMake/Ninja like that.
