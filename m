From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpkg: 1.22.6 -> 1.22.10
Date: Fri, 02 Aug 2024 07:41:14 +0000
Message-ID: <330806.rc1701434476@nixpkgs.nixlore.dev>
In-Reply-To: <330806.rc1698238096@nixpkgs.nixlore.dev>
References: <330806@nixpkgs.nixlore.dev> <330806.rc1698238096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330806#discussion_r1701434476
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
> @@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
>         --replace '"ldconfig"' \"${glibc.bin}/bin/ldconfig\"
>    '';
>  
> -  buildInputs = [ perl zlib bzip2 xz zstd libmd ];
> +  buildInputs = [ perl zlib bzip2 xz zstd libmd ] ++ lib.optional stdenv.isDarwin [ CoreServices ];

ok, respun
