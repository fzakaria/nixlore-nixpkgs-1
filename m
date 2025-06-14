From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sat, 14 Jun 2025 10:58:34 +0000
Message-ID: <407920.c2972613037@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2972613037
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following are my steps taken while debugging this, but I found and pushed a fix. I'll still leave this here for the curious.

---

The PostgreSQL failure for MacOS is exactly the same as in https://github.com/omnigres/omnigres/pull/618.

We get this:
```
-- Found postgres binary at /nix/store/81r3bq17r3zv2iz1mpsl2bgdysf0qi2j-postgresql-and-plugins-17.5/bin/postgres
-- PostgreSQL version PostgreSQL 17.5 found
-- PostgreSQL package library directory: /nix/store/81r3bq17r3zv2iz1mpsl2bgdysf0qi2j-postgresql-and-plugins-17.5/lib
-- PostgreSQL libraries: -lpgcommon -lpgport -lzstd -llz4 -lxml2 -lssl -lcrypto -lgssapi_krb5 -lz -lreadline -lm
-- PostgreSQL extension directory: /nix/store/81r3bq17r3zv2iz1mpsl2bgdysf0qi2j-postgresql-and-plugins-17.5/share/postgresql/extension
-- PostgreSQL linker options: -isysroot;/nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk;-L/nix/store/0mr2w5y44448szqy0al77p26y9cirn35-llvm-19.1.7-lib/lib;-L/nix/store/fy1l8akbxlmi6z7k92aiyqnxf81xwf9h-libxml2-2.13.8/lib;-L/nix/store/dhsgmjyvdi7bmirql4jdbq56ls12gymb-lz4-1.10.0-lib/lib;-L/nix/store/bh18spw9agz58x6sycrkpr4piam7jb1d-zstd-1.5.7/lib;-Wl,-dead_strip_dylibs,
-- PostgreSQL shared linker options: -isysroot /nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk -L/nix/store/0mr2w5y44448szqy0al77p26y9cirn35-llvm-19.1.7-lib/lib -L/nix/store/fy1l8akbxlmi6z7k92aiyqnxf81xwf9h-libxml2-2.13.8/lib -L/nix/store/dhsgmjyvdi7bmirql4jdbq56ls12gymb-lz4-1.10.0-lib/lib -L/nix/store/bh18spw9agz58x6sycrkpr4piam7jb1d-zstd-1.5.7/lib -Wl,-dead_strip_dylibs
```

Before this PR, we get this:

```
-- Found postgres binary at /nix/store/w6cjhp0006p6dwmlcp1klz3sayylg4l2-postgresql-17.5/bin/postgres
-- PostgreSQL version PostgreSQL 17.5 found
-- PostgreSQL package library directory: /nix/store/vfbfv82pvncn16k3qfpqkkl634x2n79y-postgresql-and-plugins-17.5/lib/
-- PostgreSQL libraries: -lpgcommon -lpgport -lzstd -llz4 -lxml2 -lssl -lcrypto -lgssapi_krb5 -lz -lreadline -lm
-- PostgreSQL extension directory: /nix/store/vfbfv82pvncn16k3qfpqkkl634x2n79y-postgresql-and-plugins-17.5/share/postgresql/extension
-- PostgreSQL linker options: -isysroot;/nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk;-L/nix/store/0mr2w5y44448szqy0al77p26y9cirn35-llvm-19.1.7-lib/lib;-L/nix/store/fy1l8akbxlmi6z7k92aiyqnxf81xwf9h-libxml2-2.13.8/lib;-L/nix/store/dhsgmjyvdi7bmirql4jdbq56ls12gymb-lz4-1.10.0-lib/lib;-L/nix/store/bh18spw9agz58x6sycrkpr4piam7jb1d-zstd-1.5.7/lib;-Wl,-dead_strip_dylibs,
-- PostgreSQL shared linker options: -isysroot /nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk -L/nix/store/0mr2w5y44448szqy0al77p26y9cirn35-llvm-19.1.7-lib/lib -L/nix/store/fy1l8akbxlmi6z7k92aiyqnxf81xwf9h-libxml2-2.13.8/lib -L/nix/store/dhsgmjyvdi7bmirql4jdbq56ls12gymb-lz4-1.10.0-lib/lib -L/nix/store/bh18spw9agz58x6sycrkpr4piam7jb1d-zstd-1.5.7/lib -Wl,-dead_strip_dylibs
```

The only difference is in the path to `/bin/postgres`. That's precisely the fix we're making here.

I think this is related to this line:
https://github.com/omnigres/omnigres/blob/d347be5ae1d79645ac277d19080eacba7b229cf8/cmake/PostgreSQLExtension.cmake#L246C50-L246C63

I remember having seen this a while ago elsewhere. The problem is, that `.../bin/postgres` is not the real `postgres` binary, but a wrapper. Ah, right we do this:

https://github.com/NixOS/nixpkgs/blob/d935de4ff2cdd487e535d0c775bb553536591d59/pkgs/servers/sql/postgresql/generic.nix#L468-L474

IIUC, the `PostgreSQLExtension.cmake` file in omnigres' repo tries to do the same as the `pgxs` Makefile - but without using the latter. Since we need to patch the Makefile.. we probably need to deal with this as well.

Patching the bundle-loader line to point at the real binary instead of the wrapper fixes it.
