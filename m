From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autofs: enable NIS support
Date: Sat, 09 Nov 2024 11:05:54 +0000
Message-ID: <350538.rc1835340377@nixpkgs.nixlore.dev>
In-Reply-To: <350538.rc1823496173@nixpkgs.nixlore.dev>
References: <350538@nixpkgs.nixlore.dev> <350538.rc1823496173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350538#discussion_r1835340377
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autofs/default.nix b/pkgs/os-specific/linux/autofs/default.nix
> @@ -48,9 +48,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    buildInputs = [ linuxHeaders libtirpc libxml2 libkrb5 kmod openldap sssd
> -                  openssl cyrus_sasl rpcsvc-proto ];
> +                  openssl cyrus_sasl rpcsvc-proto libnsl ];
>  
> -  nativeBuildInputs = [ flex bison pkgconf ];
> +  nativeBuildInputs = [ flex bison pkgconf libnsl.dev ];

I just tried it without this and autofs was not able to lookup mounts through NIS, so I think it is indeed required
