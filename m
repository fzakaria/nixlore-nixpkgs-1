From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: update on 2024-04-12
Date: Sat, 06 Apr 2024 17:35:34 +0000
Message-ID: <294057.c2041146689@nixpkgs.nixlore.dev>
In-Reply-To: <294057@nixpkgs.nixlore.dev>
References: <294057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294057#issuecomment-2041146689
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg mentions:
```
error: hash mismatch in fixed-output derivation '/nix/store/z01qqhvz0f0f9krzfak09gbm44n7kf47-dkjson-2.7.tar.gz.drv':
         specified: sha256-n3jS4mD1k5lFYB/R9SeaIEvWccfjFoOQSbNvqCCsiMk=
            got:    sha256-TFGmIQLy9r23Z3fx23NgUJtKARaANYi06CVfQ1ryOVw=
```
I tried a nixpkgs-review from a server which concluded the same as ofborg.

If I try a 
```
$ nix-prefetch-url http://dkolf.de/dkjson-lua/dkjson-2.7.tar.gz
path is '/nix/store/ad4i567nvggzy51r1br6cyzaic8bacyc-dkjson-2.7.tar.gz'
1jc8mhhahvxk968865p3qxqxcjr0k8kzbl8zc12rk4zmc3id4y4z
```
I get the hash currently used but not liked by ofborg (luarocks-nix uses nix-prefetch-url under the hood so that makes sense).
```
nix hash convert --hash-algo sha256 --from nix32 --hash-algo sha256 --from nix32 1jc8mhhahvxk968865p3qxqxcjr0k8kzbl8zc12rk4zmc3id4y4z
sha256-n3jS4mD1k5lFYB/R9SeaIEvWccfjFoOQSbNvqCCsiMk=
```
I tried nix-prefetch-url --unpack but once translated to sri (`sha256-kLiixxfmYtiR1ZHyghUSIqYO10D2nLSgY8uFDQtChMw=`), is still different than what ofborg reports.
I wonder how I can check that `sha256-TFGmIQLy9r23Z3fx23NgUJtKARaANYi06CVfQ1ryOVw=` is indeed correct (and eventually fix luarocks-nix to generate it)
