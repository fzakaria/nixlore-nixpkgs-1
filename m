From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] taler: 0.12 -> 0.13
Date: Thu, 29 Aug 2024 14:03:33 +0000
Message-ID: <338184.rc1736280675@nixpkgs.nixlore.dev>
In-Reply-To: <338184.patch.64af02f588cf@nixpkgs.nixlore.dev>
References: <338184@nixpkgs.nixlore.dev> <338184.patch.64af02f588cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338184#discussion_r1736280675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
> @@ -63,9 +60,27 @@ stdenv.mkDerivation {
>    preAutoreconf = ''
>      ./contrib/gana-generate.sh
>      pushd contrib
> -    find wallet-core/aml-backoffice/ -type f -printf '  %p \\\n' | sort > Makefile.am.ext
> +    rm -f Makefile.am
> +    echo 'dist_amlspapkgdata_DATA = \' > Makefile.am.ext
> +    find wallet-core/aml-backoffice/ -type f | sort | awk '{print "  " $1 " \\" }' >> Makefile.am.ext

```suggestion
    {
      echo 'dist_amlspapkgdata_DATA = \'
      find wallet-core/aml-backoffice/ -type f | sort | awk '{print "  " $1 " \\" }'
    }  >> Makefile.am.ext
```
