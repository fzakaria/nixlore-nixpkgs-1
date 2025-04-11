From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Fri, 11 Apr 2025 13:25:29 +0000
Message-ID: <366922.rc2039562957@nixpkgs.nixlore.dev>
In-Reply-To: <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev> <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#discussion_r2039562957
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-mpOyt9/ax3zrpaVYpYDnRmfdb+3kWFuR7vtg8Dty3yM=";
>      };
>  
> +  patches = [
> +    ./mingw-shared.patch
> +  ];

Would it make sense to make the patch conditional to host platform being mingw? That way this would be zero rebuilds on any other platform i believe
