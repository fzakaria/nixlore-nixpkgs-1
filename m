From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 01:17:39 +0000
Message-ID: <325926.rc1671428614@nixpkgs.nixlore.dev>
In-Reply-To: <325926.patch.311277204d03@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev> <325926.patch.311277204d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#discussion_r1671428614
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -83,34 +83,32 @@ stdenv.mkDerivation rec {
> [...]
> -    for folder in $libFolders; do
> -      $MAKE -C $folder install
> -    done
> -
> -    runHook postInstall
> +  preInstall = ''
> +    mkdir -p "$lib"/{bin,sbin,lib/pkgconfig,share/{et,man/man1}}
>    '';

So basically the original derivation was forcibly overriding a bunch of standard steps to avoid compiling certain parts that would have resulted in a circular dependency, right?
