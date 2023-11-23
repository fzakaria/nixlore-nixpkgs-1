From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix build on clang 12+
Date: Thu, 23 Nov 2023 00:08:05 +0000
Message-ID: <269340.c1823679451@nixpkgs.nixlore.dev>
In-Reply-To: <269340@nixpkgs.nixlore.dev>
References: <269340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269340#issuecomment-1823679451
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why but I get this when running nixpkgs-review

```
       … while querying the derivation named 'postgis-3.4.0'

       … while calling the 'getAttr' builtin

         at /builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'postgis-3.4.0'
         whose name attribute is located at /home/kirillvr/.cache/nixpkgs-review/pr-269340-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'NIX_LDFLAGS' of derivation 'postgis-3.4.0'

         at /home/kirillvr/.cache/nixpkgs-review/pr-269340-1/nixpkgs/pkgs/servers/sql/postgresql/ext/postgis.nix:34:3:

           33|   # postgis config directory assumes /include /lib from the same root for json-c library
           34|   NIX_LDFLAGS = "-L${lib.getLib json_c}/lib"
             |   ^
           35|     # Work around https://github.com/NixOS/nixpkgs/issues/166205.

       … from call site

         at /home/kirillvr/.cache/nixpkgs-review/pr-269340-1/nixpkgs/pkgs/servers/sql/postgresql/ext/postgis.nix:36:7:

           35|     # Work around https://github.com/NixOS/nixpkgs/issues/166205.
           36|     + lib.optionalString stdenv.cc.isClang " -l${stdenv.cc.libcxx.cxxabi.libName}";
             |       ^
           37|

       … while calling 'optionalString'

         at /home/kirillvr/.cache/nixpkgs-review/pr-269340-1/nixpkgs/lib/strings.nix:257:5:

          256|     # String to return if condition is true
          257|     string: if cond then string else "";
             |     ^
          258|

       error: value is null while a set was expected
```
