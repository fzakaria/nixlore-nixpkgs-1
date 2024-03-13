From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] refind: add runtime dependencies
Date: Wed, 13 Mar 2024 13:42:25 +0000
Message-ID: <294997.rc1523286618@nixpkgs.nixlore.dev>
In-Reply-To: <294997.rc1523254848@nixpkgs.nixlore.dev>
References: <294997@nixpkgs.nixlore.dev> <294997.rc1523254848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294997#discussion_r1523286618
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
> @@ -26,7 +35,8 @@ stdenv.mkDerivation rec {
>      ./0001-toolchain.patch
>    ];
>  
> -  buildInputs = [ gnu-efi ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ gnu-efi efibootmgr openssl sbsigntool ];

Apologies! Fixed now.
