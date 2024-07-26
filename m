From: "roworu" <roworu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-6_0
Date: Fri, 26 Jul 2024 09:59:18 +0000
Message-ID: <330060.c2252403403@nixpkgs.nixlore.dev>
In-Reply-To: <330060@nixpkgs.nixlore.dev>
References: <330060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330060#issuecomment-2252403403
X-GitHub-Login: roworu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I'm new to NixOS, and also facing this problem:
```
       > scons build flags: -j8 --release --ssl --wiredtiger=on --js-engine=mozjs --use-sasl-client --disable-warnings-as-errors VARIANT_DIR=nixos --link-model=static MONGO_VERSION=6.0.16 --use-system-boost --use-system-pcre --use-system-snappy --use-system-yaml --use-system-zlib --use-system-tcmalloc CC=gcc CXX=g++ AR=ar DESTDIR=/nix/store/riy45mlssiwl135vllp2jcik0ww5rm3w-mongodb-6.0.16
       > scons: Reading SConscript files ...
       > ModuleNotFoundError: No module named 'imp':
       >   File "/build/source/SConstruct", line 46:
       >     from buildscripts import moduleconfig
       >   File "/build/source/buildscripts/moduleconfig.py", line 30:
       >     import imp
       For full logs, run 'nix log /nix/store/238bqyym71dwgsr3gcd6zjnbxgsgbbb3-mongodb-6.0.16.drv'.
```
How can I apply that fix? I just updated my NixOS system flake to latest version:
`nix flake update /etc/nixos`
But still getting error during system rebuild:
`sudo nixos-rebuild switch --flake /etc/nixos#nixos --upgrade --show-trace`
