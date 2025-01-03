From: "philippmd" <philippmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DuckDB Extensions
Date: Fri, 03 Jan 2025 14:40:59 +0000
Message-ID: <370630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370630
X-GitHub-Login: philippmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

DuckDB from nixpkgs does not support extensions. I assume this is due to a libcxx, or ABI mismatch.
The extension mechanism from DuckDB relies on statically compiling DuckDB instances into the extensions. These extensions are then loaded dynamically by DuckDB at runtime.

For correct behavior of some extensions it is important that DuckDB can catch exceptions thrown by the extension.

All extensions(?) should be built against the official DuckDB binary which seems to differ from the nix DuckDB binary (but I don't know in what sense). I guess that a potential fix could be building duckdb extensions in nixpkgs, but I'm not sure if that makes sense, especially since extensions could be closed source.

Note that I'm a nix newbie so sorry if this doesn't make 100% sense.

## Steps To Reproduce

Steps to reproduce the behavior. I'm using the official delta extension for showcasing but every extension that throws exceptions will suffer the same issue:
```
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/release-24.11.tar.gz -p duckdb

duckdb
v1.1.3 19864453f7
Enter ".help" for usage hints.
Connected to a transient in-memory database.
Use ".open FILENAME" to reopen on a persistent database.
D install delta;
D load delta;
D SELECT * FROM delta_scan('az://my-container/my-table');
libc++abi: terminating due to uncaught exception of type duckdb::IOException: {"exception_type":"IO","exception_message":"Hit DeltaKernel FFI error (from: While trying to read from delta table: 'az://my-container/my-table/'): Hit error: 8 (ObjectStoreError) with message (Error interacting with object store: Generic MicrosoftAzure error: Account must be specified)"}
[1]    70909 abort      duckdb
```
## Expected behavior

I would expect the exception to be caught and execution to continue. E.g. if I download the official duckdb binary from the website (`wget https://github.com/duckdb/duckdb/releases/download/v1.1.3/duckdb_cli-osx-universal.zip && unzip duckdb_cli-osx-universal.zip`)
```
❯ ./duckdb
v1.1.3 19864453f7
Enter ".help" for usage hints.
Connected to a transient in-memory database.
Use ".open FILENAME" to reopen on a persistent database.
D install delta;
D load delta;
D SELECT * FROM delta_scan('az://my-container/my-table');
IO Error: Hit DeltaKernel FFI error (from: While trying to read from delta table: 'az://my-container/my-table/'): Hit error: 8 (ObjectStoreError) with message (Error interacting with object store: Generic MicrosoftAzure error: Account must be specified)
D
```
## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/zgzjib5vbxl9l2ridhjfvs1ll6lil8s6-source`
```
## Notify maintainers
@costrouc @cpcloud

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370630
