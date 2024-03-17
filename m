From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 00:39:00 +0000
Message-ID: <296461.rc1527383024@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.b94894662332@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.b94894662332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527383024
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  souceRoot = "${src.name}/libmambapy";
> +
> +  preBuild = ''
> +    mkdir cmake-build
> +    cd cmake-build
> +    cmake $src -GNinja -DBUILD_LIBMAMBAPY=on

You could still pass `$cmakeFlags` here and define then as an attribute pass to `mkDerivation`. Idk how to do this well, but here's possibly a similar case: https://github.com/SomeoneSerge/dust3r.nix/blob/4fd7d61310f2289ba9843c9854aaaf59837eafbd/nix/magnum-bindings/package.nix#L41-L50

Also I noticed `libmambapy` uses `skbuild`, which means you can pass most of the flags by re-exporting `cmakeFlags` as `CMAKE_ARGS`: https://github.com/NixOS/nixpkgs/blob/76de45b55faf23da7cad2a2ca1136da5cd4df95b/pkgs/development/python-modules/mitsuba3/default.nix#L90-L104

("most" rather than "all" because space-splitting and `cmakeFlagsArray`...)
