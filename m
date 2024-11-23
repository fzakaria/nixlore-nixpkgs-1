From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlog: fix build
Date: Sat, 23 Nov 2024 13:49:37 +0000
Message-ID: <358363.rc1855197770@nixpkgs.nixlore.dev>
In-Reply-To: <358363.rc1855172538@nixpkgs.nixlore.dev>
References: <358363@nixpkgs.nixlore.dev> <358363.rc1855172538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358363#discussion_r1855197770
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlog/package.nix b/pkgs/by-name/zl/zlog/package.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  preBuild = ''
> +    makeFlagsArray+=(CFLAGS="-Wno-pointer-to-int-cast -Wno-newline-eof")
> +  '';
> +
> +

@wegank done
