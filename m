From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Tue, 07 May 2024 12:09:49 +0000
Message-ID: <309788.c2098258875@nixpkgs.nixlore.dev>
In-Reply-To: <309788@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#issuecomment-2098258875
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will have a look at darwin failures later today. Probably stale patches we might have to skip.

Probably not patches, but a Darwin framework (and yes, again from gettext 0.22):

```
ld: framework not found CoreServices
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:3284: gcov] Error 1
make[3]: *** Waiting for unfinished jobs....
```

The failure is resolved by adding `darwin.apple_sdk.frameworks.CoreServices` in `pkgs/development/compilers/gcc/common/dependencies.nix`. But then, the linker crashes...

```
ld: warning: object file (/nix/store/blrfnaa900q44i0zjlpn6xlvgdzcfxx7-Libsystem-1238.60.2/lib/dylib1.10.5.o) was built for newer macOS version (10.6) than being linked (10.5)
ld: warning: dylib (/nix/store/h9px1psvwxbvh6i731gf827xvphkjr90-gettext-0.21.1/lib/libintl.dylib) was built for newer macOS version (10.12) than being linked (10.5)
0  0x10084929c  __assert_rtn + 156
1  0x100a8ed58  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 440
2  0x100a8b874  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 5396
3  0x100a8d177  ld::passes::stubs::Pass::process(ld::Internal&) + 3927
4  0x100a8d9ab  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 123
5  0x10084a2ff  main + 895
A linker snapshot was created at:
        /tmp/libgcc_s.dylib-2024-04-07-122423.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 790.
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:1005: libgcc_s.dylib] Error 1
```

That issue doesn't exist on aarch64-darwin, where GCC 14 builds fine, with the patch for aarch64-darwin support from Homebrew/homebrew-core#170561.
