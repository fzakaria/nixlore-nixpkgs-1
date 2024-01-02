From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Tue, 02 Jan 2024 13:23:11 +0000
Message-ID: <278079.rc1439445462@nixpkgs.nixlore.dev>
In-Reply-To: <278079.patch.e4eea8374c31@nixpkgs.nixlore.dev>
References: <278079@nixpkgs.nixlore.dev> <278079.patch.e4eea8374c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278079#discussion_r1439445462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -85,14 +89,15 @@ stdenv.mkDerivation {
> [...]
>      ++ lib.optional withKerberos (assert libkrb5 != null; "--with-kerberos5=${libkrb5}")
>      ++ lib.optional stdenv.isDarwin "--disable-libutil"
>      ++ lib.optional (!linkOpenssl) "--without-openssl"
>      ++ lib.optional withLdns "--with-ldns"
>      ++ extraConfigureFlags;
>  
> -  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}= [ "-laudit" ] ++ lib.optionals withKerberos [ "-lkeyutils" ];
> +  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}= [ "-laudit" ] ++ lib.optionals withKerberos [ "-lkeyutils" ] ++ lib.optionals withLdns [ "-lcrypto" ];

```suggestion
  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null} = [ "-laudit" ]
    ++ lib.optional withKerberos "-lkeyutils"
    ++ lib.optional withLdns "-lcrypto";
```
