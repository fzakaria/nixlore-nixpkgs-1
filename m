From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autofs: enable NIS support
Date: Wed, 30 Oct 2024 22:07:33 +0000
Message-ID: <350538.rc1823496173@nixpkgs.nixlore.dev>
In-Reply-To: <350538@nixpkgs.nixlore.dev>
References: <350538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350538#discussion_r1823496173
X-GitHub-Login: FliegendeWurst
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

```suggestion
  nativeBuildInputs = [ flex bison pkgconf ];
```
Seems to build with NIS support without this too.
