From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gossip: add missing dependencies
Date: Thu, 12 Sep 2024 12:21:56 +0000
Message-ID: <341182.rc1756752023@nixpkgs.nixlore.dev>
In-Reply-To: <341182.patch.fa7001de6db2@nixpkgs.nixlore.dev>
References: <341182@nixpkgs.nixlore.dev> <341182.patch.fa7001de6db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341182#discussion_r1756752023
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
> @@ -84,10 +99,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> -  postFixup = ''
> -    patchelf $out/bin/gossip \
> -      --add-rpath ${lib.makeLibraryPath [ libGL libxkbcommon wayland ]}
> -  '';
> +  postFixup =
> +    if !stdenv.isDarwin then

lib.optionalString (!stdenv.isDarwin) ''
