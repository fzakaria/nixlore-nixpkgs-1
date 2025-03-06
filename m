From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cfitsio,libvmaf}: fix cross build for FreeBSD
Date: Thu, 06 Mar 2025 10:20:38 +0000
Message-ID: <387505.rc1983088165@nixpkgs.nixlore.dev>
In-Reply-To: <387505.patch.cc5629f83e17@nixpkgs.nixlore.dev>
References: <387505@nixpkgs.nixlore.dev> <387505.patch.cc5629f83e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387505#discussion_r1983088165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
> @@ -31,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
>      xxd
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
> +    substituteInPlace meson.build --replace-fail '_XOPEN_SOURCE=600' '_XOPEN_SOURCE=700'

Would be cool if we could upstream this as a next step
