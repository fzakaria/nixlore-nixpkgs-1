From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DuckDB Extensions
Date: Sat, 04 Jan 2025 01:59:50 +0000
Message-ID: <370630.c2570001556@nixpkgs.nixlore.dev>
In-Reply-To: <370630@nixpkgs.nixlore.dev>
References: <370630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370630#issuecomment-2570001556
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ otool -L delta.duckdb_extension
delta.duckdb_extension:
        @rpath/delta.duckdb_extension (compatibility version 0.0.0, current version 0.0.0)
...
        /usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 1700.255.5)
```
```
$ otool -L result/bin/duckdb
       /nix/store/8ms7abrwg2nbqdjdcdf1aig4y7yha4v7-openssl-3.3.2/lib/libssl.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/8ms7abrwg2nbqdjdcdf1aig4y7yha4v7-openssl-3.3.2/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/86vs8mxfpzzw6vjrqv1ml9734qz83g8h-libcxx-19.1.5/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
```
it is an issue linking to different c++ libraries as it is possible to get the desired behavior by using the system c++ library in duckdb.
```
$ nix-shell -p duckdb
$ cp `which duckdb` duckdb-sysc++
$ install_name_tool -change `otool -L duckdb-sysc++|awk '/libc\+\+/{ print $1 }'` /usr/lib/libc++.1.dylib duckdb-sysc++
$ ./duckdb-sysc++ <<< "install delta; load delta; SELECT * FROM delta_scan('az://my-container/my-table');"
 IO Error: Hit DeltaKernel FFI error (from: While trying to read from delta table: 'az://my-container/my-table/'): Hit error: 8 (ObjectStoreError) with message (Error interacting with object store: Generic MicrosoftAzure error: Account must be specified)
```
it seems impossible to update `libc++` in the extension and extension is also signed which would likely invalidate the signature.
```
$ install_name_tool -change /usr/lib/libc++.1.dylib `otool -L $(which duckdb)|awk '/libc\+\+/{ print $1 }'` delta.duckdb_extension
install_name_tool: fatal error: the __LINKEDIT segment does not cover the end of the file (can't be processed) in: delta.duckdb_extension
```
