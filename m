From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: move to by-name and clean up
Date: Fri, 20 Jun 2025 10:08:44 +0000
Message-ID: <414670.rc2158562736@nixpkgs.nixlore.dev>
In-Reply-To: <414670.rc2133575276@nixpkgs.nixlore.dev>
References: <414670@nixpkgs.nixlore.dev> <414670.rc2133575276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414670#discussion_r2158562736
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaelch/package.nix b/pkgs/by-name/me/mediaelch/package.nix
> @@ -47,36 +52,31 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    # libmediainfo.so.0 is loaded dynamically
>    qtWrapperArgs = [
>      "--prefix LD_LIBRARY_PATH : ${libmediainfo}/lib"
>    ];
>  
> +  doCheck = true;

Still not running any tests. Do we need `ctestCheckHook`?
