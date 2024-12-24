From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: monero-cli
Date: Tue, 24 Dec 2024 09:17:59 +0000
Message-ID: <367857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367857
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `monero-cli` on current master (7dcb1a29b6da3524f4ae5499f5c348dde40a711a)

## Build log

Build Log
```
[...]
monero-cli> /build/source/src/rpc/core_rpc_server.cpp:3270:0:   required from here
monero-cli>  3270 |       const std::string span_connection_id = epee::string_tools::pod_to_hex(span.connection_id);
monero-cli> /build/source/contrib/epee/include/span.h:165:34: error: static assertion failed: source type may have padding
monero-cli>   165 |     static_assert(!has_padding<T>(), "source type may have padding");
monero-cli>       |                    ~~~~~~~~~~~~~~^~
monero-cli> /build/source/contrib/epee/include/span.h:165:34: note: '! epee::has_padding<boost::uuids::uuid>()' evaluates to false
monero-cli> make[2]: *** [src/rpc/CMakeFiles/obj_rpc.dir/build.make:104: src/rpc/CMakeFiles/obj_rpc.dir/core_rpc_server.cpp.o] Error 1
monero-cli> make[1]: *** [CMakeFiles/Makefile2:2114: src/rpc/CMakeFiles/obj_rpc.dir/all] Error 2
monero-cli> make: *** [Makefile:146: all] Error 2
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 25.05 (Warbler), 25.05.20241212.2f91aa2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(wogan): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/gffj8gl72kb46j9k5g1yg1qc5jrzb7b4-source`

## Notify maintainers

@philipmw @rnhmjoj

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367857
