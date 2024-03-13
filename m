From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] refind: add runtime dependencies
Date: Wed, 13 Mar 2024 13:24:06 +0000
Message-ID: <294997.rc1523254848@nixpkgs.nixlore.dev>
In-Reply-To: <294997.patch.e8b29f4c394c@nixpkgs.nixlore.dev>
References: <294997@nixpkgs.nixlore.dev> <294997.patch.e8b29f4c394c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294997#discussion_r1523254848
X-GitHub-Login: SuperSandro2000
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

If they are only used in postInstall, then adding them here is a noop.
