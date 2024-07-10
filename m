From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 02:16:12 +0000
Message-ID: <325926.rc1671464411@nixpkgs.nixlore.dev>
In-Reply-To: <325926.rc1671428614@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev> <325926.rc1671428614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#discussion_r1671464411
X-GitHub-Login: de11n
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

Like I said in another comment, I think the original derivation was trying to avoid `libedit` and `bison` and it found a way to do that by just building the shared objects. But we can avoid them differently.

It's also fair to say that the original derivation was optimized for the common case: `libkrb5` is used far more than `krb5`. But, that causes issues as I describe in the PR description.
