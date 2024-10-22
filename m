From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Tue, 22 Oct 2024 09:22:42 +0000
Message-ID: <348756.rc1810341327@nixpkgs.nixlore.dev>
In-Reply-To: <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1810341327
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    ./configure --prefix=$out --without-tls
> +    make
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = "make check";
> +
> +  installPhase = "make install";

I'm not really sure about this section. Though it is not my area of expertise, so I don't want to give you a blocking review either.

For now:
1. Move `./autogen.sh` and `./configure` to `configurePhase`. Add `runHook preConfigure` and `runHook postConfigure` at the beginning and at the end of the phase respectively.
2. Remove buildPhase, `make` should be invoked by mkDerivation automatically.
3. You can try omitting installPhase as well, but I am not very sure.
