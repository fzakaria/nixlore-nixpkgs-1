From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblas: fix build with boost 1.86
Date: Mon, 30 Dec 2024 12:38:15 +0000
Message-ID: <369334.c2565432593@nixpkgs.nixlore.dev>
In-Reply-To: <369334@nixpkgs.nixlore.dev>
References: <369334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369334#issuecomment-2565432593
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> alternatively can fix the compile error by removing `-std=c++98'.
> 
> ```diff
> diff --git a/pkgs/by-name/li/libLAS/package.nix b/pkgs/by-name/li/libLAS/package.nix
> index 5bec9b5f2075..f5e3ce2b0e84 100644
> --- a/pkgs/by-name/li/libLAS/package.nix
> +++ b/pkgs/by-name/li/libLAS/package.nix
> @@ -45,6 +45,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} -std=c++98 -ansi")' '#'
> +  '';
> +
>    nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
>    buildInputs = [
>      boost
> ```

Thank you @paparodeo , looks as a good idea.
