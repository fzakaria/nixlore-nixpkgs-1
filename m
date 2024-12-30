From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: fix build
Date: Mon, 30 Dec 2024 12:32:05 +0000
Message-ID: <369354.rc1899513791@nixpkgs.nixlore.dev>
In-Reply-To: <369354.patch.d5c857825bdd@nixpkgs.nixlore.dev>
References: <369354@nixpkgs.nixlore.dev> <369354.patch.d5c857825bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369354#discussion_r1899513791
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdesktop/package.nix b/pkgs/by-name/rd/rdesktop/package.nix
> @@ -48,6 +48,12 @@ stdenv.mkDerivation (rec {
>      "--disable-smartcard"
>    ] ++ lib.optional (!enableCredssp) "--disable-credssp";
>  
> +  env = {
> +    NIX_CFLAGS_COMPILE = toString [
> +      "-Wno-error=incompatible-pointer-types"

looks like a real bug that shouldn't be disabled: https://src.fedoraproject.org/rpms/rdesktop/blob/rawhide/f/53ba87dc174175e98332e22355ad8662c02880d6.patch
