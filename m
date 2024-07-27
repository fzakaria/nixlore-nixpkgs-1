From: "denbeigh2000" <denbeigh2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: fix darwin build by disabling system binding
Date: Sat, 27 Jul 2024 22:03:26 +0000
Message-ID: <330366.rc1694023707@nixpkgs.nixlore.dev>
In-Reply-To: <330366.rc1693961373@nixpkgs.nixlore.dev>
References: <330366@nixpkgs.nixlore.dev> <330366.rc1693961373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330366#discussion_r1694023707
X-GitHub-Login: denbeigh2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = if stdenv.isDarwin then [ fuse ] else [ fuse3 ];
>  
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    export configureFlags="--disable-macos-fs-link"
> +  '';

slick, thx
