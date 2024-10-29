From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Tue, 29 Oct 2024 19:40:09 +0000
Message-ID: <351919.rc1821433382@nixpkgs.nixlore.dev>
In-Reply-To: <351919.patch.d6324880a47f@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev> <351919.patch.d6324880a47f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#discussion_r1821433382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -463,7 +463,7 @@ in {
>            buildInputs = [ uwimap openssl pam pcre2 libkrb5 ];
>            configureFlags = [ "--with-imap=${uwimap}" "--with-imap-ssl" "--with-kerberos" ];
>            # Using version from PECL on new PHP versions.
> -          enable = lib.versionOlder php.version "8.3";

I agree that the other instances should use `meta.broken` but this one specifically is needed to be filtered out on PHP > 8.3 since the PHP 8.4 source tree stopped shipping it and this broken derivation would shadow the fallback definition above.
