From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsync: fix build
Date: Mon, 30 Dec 2024 11:06:22 +0000
Message-ID: <368971.rc1899467410@nixpkgs.nixlore.dev>
In-Reply-To: <368971.patch.071f88331374@nixpkgs.nixlore.dev>
References: <368971@nixpkgs.nixlore.dev> <368971.patch.071f88331374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368971#discussion_r1899467410
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
> @@ -9,10 +9,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # https://github.com/cph6/zsync/issues/20
> +    ./fix-build-with-gcc-14.patch
> +  ];
> +
>    env = lib.optionalAttrs stdenv.cc.isClang {

Is this still needed with your gcc14  patch?
