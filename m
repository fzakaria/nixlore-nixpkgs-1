From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: fix build
Date: Mon, 30 Dec 2024 12:55:28 +0000
Message-ID: <369354.rc1899526278@nixpkgs.nixlore.dev>
In-Reply-To: <369354.patch.d5c857825bdd@nixpkgs.nixlore.dev>
References: <369354@nixpkgs.nixlore.dev> <369354.patch.d5c857825bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369354#discussion_r1899526278
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdesktop/package.nix b/pkgs/by-name/rd/rdesktop/package.nix
> @@ -48,6 +49,13 @@ stdenv.mkDerivation (rec {
> [...]
>    ] ++ lib.optional (!enableCredssp) "--disable-credssp";
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/rdesktop/rdesktop/commit/53ba87dc174175e98332e22355ad8662c02880d6.patch";
> +      hash = "sha256-ORGHdabSu9kVkNovweqFVS53dx6NbiryPlgi6Qp83BA=";
> +    })
> +  ];

thanks for adding the patch.

looking over https://src.fedoraproject.org/rpms/rdesktop/tree/rawhide I think there are a couple more that are relevant.

https://src.fedoraproject.org/rpms/rdesktop/blob/rawhide/f/rdesktop-configure-c99.patch
fixes a config check from failing due to implicit function definition.

https://src.fedoraproject.org/rpms/rdesktop/blob/rawhide/f/394.patch
reorders a null check to avoid dereferencing a null pointer.
also available: https://github.com/rdesktop/rdesktop/commit/105c8cb69facf26238cd48f14ca9dbc0ff6be6bd

I don't have any knowledge on the final one.
https://src.fedoraproject.org/rpms/rdesktop/blob/rawhide/f/rdesktop-crypto.patch
