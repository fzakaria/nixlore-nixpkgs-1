From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Tue, 02 Jul 2024 22:41:05 +0000
Message-ID: <278079.rc1663243844@nixpkgs.nixlore.dev>
In-Reply-To: <278079.rc1546318138@nixpkgs.nixlore.dev>
References: <278079@nixpkgs.nixlore.dev> <278079.rc1546318138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278079#discussion_r1663243844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -85,14 +89,17 @@ stdenv.mkDerivation {
> [...]
>      ++ lib.optional (!linkOpenssl) "--without-openssl"
>      ++ lib.optional withLdns "--with-ldns"
>      ++ extraConfigureFlags;
>  
> -  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}= [ "-laudit" ] ++ lib.optionals withKerberos [ "-lkeyutils" ];
> +  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null} = [ "-laudit" ]
> +    ++ lib.optional withKerberos "-lkeyutils"
> +    ++ lib.optional withLdns "-lcrypto";

It looks like this is a general issue for also two other libraries.
