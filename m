From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84: 8.4.0beta3 -> 8.4.0RC3
Date: Sat, 02 Nov 2024 08:23:25 +0000
Message-ID: <353025.rc1826525067@nixpkgs.nixlore.dev>
In-Reply-To: <353025.rc1826441079@nixpkgs.nixlore.dev>
References: <353025@nixpkgs.nixlore.dev> <353025.rc1826441079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353025#discussion_r1826525067
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/fix-paths-php84.patch b/pkgs/development/interpreters/php/fix-paths-php84.patch
> @@ -13,15 +13,16 @@ index e46acf0928..ee8e5a88f8 100644
> [...]
> +   AS_VERSION_COMPARE([$APACHE_VERSION], [2.4.0],
> +     [AC_MSG_ERROR([Please note that Apache version >= 2.4 is required])])
>   
> --  APXS_LIBEXECDIR='$(INSTALL_ROOT)'`$APXS -q LIBEXECDIR`
> +-  APXS_LIBEXECDIR='$(INSTALL_ROOT)'$($APXS -q LIBEXECDIR)
>  +  APXS_LIBEXECDIR="$prefix/modules"
> -   if test -z `$APXS -q SYSCONFDIR`; then
> +   if test -z $($APXS -q SYSCONFDIR); then

It is one of long standing patch we have, we have a similar version for PHP < 8.4 https://github.com/NixOS/nixpkgs/blob/397a2540e62c3a4a9b87a1a5e5d4424c79e110bc/pkgs/development/interpreters/php/fix-paths-php7.patch

I updated it to resolve some conflicts without thinking about it too much but it is likely something could be upstreamed so we do not have to carry it.
