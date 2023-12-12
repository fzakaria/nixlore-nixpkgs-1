From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: fix soname of libgerbil on darwin
Date: Tue, 12 Dec 2023 19:47:35 +0000
Message-ID: <273803.rc1424501670@nixpkgs.nixlore.dev>
In-Reply-To: <273803.rc1424448147@nixpkgs.nixlore.dev>
References: <273803@nixpkgs.nixlore.dev> <273803.rc1424448147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273803#discussion_r1424501670
X-GitHub-Login: hgmich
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

Appears there's a fun caveat: `fixDarwinDylibNames` fails because it attempts to process all files with the pattern `*.so.*`; gerbil outputs the linker flags for `libgerbil.so` as `libgerbil.so.ldd`, which means `fixDarwinDylibNames` attempts and fails to fixup it's soname, causing the build to fail.
