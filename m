From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-desktop-viewer: 0.1.4 -> 0.2.2
Date: Sat, 21 Jun 2025 05:41:25 +0000
Message-ID: <418195.c2993347785@nixpkgs.nixlore.dev>
In-Reply-To: <418195@nixpkgs.nixlore.dev>
References: <418195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418195#issuecomment-2993347785
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to build & run successfully, but when I look at the logs I see the following linker warnings repeated for a bunch of the DuckDB bindings.
```
ld: warning: object file (/private/tmp/nix-build-otel-desktop-viewer-0.2.2.drv-0/go/pkg/mod/github.com/duckdb/duckdb-go-bindings/darwin-arm64@v0.1.10//libduckdb_static.a(unoptimized_statement_verifier.cpp.o)) was built for newer macOS version (14.0) than being linked (11.3)
```
I changed the `apple-sdk` version a few times (`apple-sdk_12` and `apple-sdk_15`) but that didn't seem to do anything.

  probably unrelated </summary

when I inspect the binary w/ `otool -L`, I also see that it links against `libresolv` & `libcxx`:
```
❯ otool -L ./result/bin/otel-desktop-viewer
./result/bin/otel-desktop-viewer:
        /nix/store/ml7rlz2qfk7dpkg02af2gx7x97wzckcg-libresolv-83/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1775.118.101)
        /System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 59754.100.106)
        /nix/store/89dycbirpb9j8ckz74xwa0r2b4n82d0x-libcxx-19.1.7/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
```
...but I don't think that has any bearing on the linker errors since those look like they're coming from archives
