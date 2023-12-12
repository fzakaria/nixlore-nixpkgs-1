From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: fix soname of libgerbil on darwin
Date: Tue, 12 Dec 2023 19:52:51 +0000
Message-ID: <273803.rc1424506651@nixpkgs.nixlore.dev>
In-Reply-To: <273803.rc1424448147@nixpkgs.nixlore.dev>
References: <273803@nixpkgs.nixlore.dev> <273803.rc1424448147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273803#discussion_r1424506651
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
> @@ -106,6 +106,9 @@ stdenv.mkDerivation rec {
>      ./install.sh
>      (cd $out/bin ; ln -s ../gerbil/bin/* .)
>      runHook postInstall
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    libgerbil="$(realpath "$out/gerbil/lib/libgerbil.so")"
> +    install_name_tool -id "$libgerbil" "$libgerbil"

Oh, in that case, not using `fixDarwinDylibNames` is perfectly fine. The change in #202575 has indeed broken a few packages.
