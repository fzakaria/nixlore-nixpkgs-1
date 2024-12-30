From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: fix build
Date: Mon, 30 Dec 2024 12:42:48 +0000
Message-ID: <369354.rc1899519551@nixpkgs.nixlore.dev>
In-Reply-To: <369354.rc1899513791@nixpkgs.nixlore.dev>
References: <369354@nixpkgs.nixlore.dev> <369354.rc1899513791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369354#discussion_r1899519551
X-GitHub-Login: Bot-wxt1221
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

@paparodeo Done.
