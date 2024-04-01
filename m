From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Mon, 01 Apr 2024 13:12:04 +0000
Message-ID: <278079.rc1546318138@nixpkgs.nixlore.dev>
In-Reply-To: <278079.patch.e4eea8374c31@nixpkgs.nixlore.dev>
References: <278079@nixpkgs.nixlore.dev> <278079.patch.e4eea8374c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278079#discussion_r1546318138
X-GitHub-Login: wolfgangwalther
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

Maybe create an issue upstream to ask ldns to add either `Requires.private` or `Libs.private = -lcrypto` to their `.pc` file?
