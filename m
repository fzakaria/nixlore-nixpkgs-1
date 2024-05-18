From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: Fix build on native FreeBSD
Date: Sat, 18 May 2024 17:20:54 +0000
Message-ID: <311788.rc1605821550@nixpkgs.nixlore.dev>
In-Reply-To: <311788.rc1605779178@nixpkgs.nixlore.dev>
References: <311788@nixpkgs.nixlore.dev> <311788.rc1605779178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311788#discussion_r1605821550
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -63,7 +63,8 @@ stdenv.mkDerivation {
>    installFlags = [ "TEXMF=$(out)/texmf-dist" ];
>    installTargets = [ "install" "install-tex" ];
>  
> -  nativeCheckInputs = [ procps ];
> +  nativeCheckInputs = [ procps ]
> +    ++ optional stdenv.buildPlatform.isFreeBSD [ freebsd.locale ];

Indeed it should. Fix pushed.
