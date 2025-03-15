From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: simplify toolchain selection"
Date: Sat, 15 Mar 2025 11:01:25 +0000
Message-ID: <389485.c2726443247@nixpkgs.nixlore.dev>
In-Reply-To: <389485@nixpkgs.nixlore.dev>
References: <389485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389485#issuecomment-2726443247
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kerne;s built using GCC are fine. I found one issue building `pkgsLLVM.linux_6_12`:

```
┃        >   BINDGEN rust/bindings/bindings_generated.rs
┃        > Unable to generate bindings: clang diagnosed error: error: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
┃        > make[3]: *** [../rust/Makefile:298: rust/bindings/bindings_generated.rs] Error 1
┃        > make[3]: *** Deleting file 'rust/bindings/bindings_generated.rs'
┃        > make[2]: *** [/build/linux-6.12.18/Makefile:1210: prepare] Error 2
┃        > make[1]: *** [/build/linux-6.12.18/Makefile:224: __sub-make] Error 2
┃        > make[1]: Leaving directory '/build/linux-6.12.18/build'
┃        > make: *** [Makefile:224: __sub-make] Error 2
```

This is weird, because `-Werror` is not set:

```
# CONFIG_WERROR is not set
```
