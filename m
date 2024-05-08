From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Wed, 08 May 2024 12:03:32 +0000
Message-ID: <309788.c2100423682@nixpkgs.nixlore.dev>
In-Reply-To: <309788@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#issuecomment-2100423682
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created an ld-wrapper around ld-prime from the latest command-line tools. It also crashes. Next steps are trying to build the bootstrap stage with GCC 13 (in case GCC is somehow causing clang to generate bad code). If that doesn’t work, then try linking with LLD.

```
ld: warning: -single_module is obsolete
ld: warning: duplicate -rpath '/Users/reckenrode/Developer/nixpkgs/outputs/lib/lib' ignored
ld: warning: duplicate -rpath '/nix/store/krwh63risgpkdw9x3d6ih9jqadl6v3aa-Libsystem-1238.60.2/lib' ignored
ld: warning: duplicate -rpath '/Users/reckenrode/Developer/nixpkgs/outputs/lib/lib' ignored
ld: warning: duplicate -rpath '/nix/store/krwh63risgpkdw9x3d6ih9jqadl6v3aa-Libsystem-1238.60.2/lib' ignored
ld: warning: duplicate -rpath '/Users/reckenrode/Developer/nixpkgs/outputs/lib/lib' ignored
ld: warning: duplicate -rpath '/nix/store/krwh63risgpkdw9x3d6ih9jqadl6v3aa-Libsystem-1238.60.2/lib' ignored
ld: warning: support for macOS with 10.5 minimum deployment target is deprecated and will be removed in future release
ld: warning: object file (//nix/store/krwh63risgpkdw9x3d6ih9jqadl6v3aa-Libsystem-1238.60.2/lib/dylib1.10.5.o) was built for newer macOS version (10.6) than being linked (10.5)
0  0x102941807  __assert_rtn + 137
1  0x102952223  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) (.cold.1) + 35
2  0x1028802ef  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 431
3  0x10287ca3c  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 5484
4  0x10287df00  ld::passes::stubs::Pass::process(ld::Internal&) + 1792
5  0x10287e46d  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 109
6  0x1026ce75e  main + 1070
A linker snapshot was created at:
	/tmp/libgcc_s.dylib-2024-05-08-075121.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ld.hpp, line 1045.
collect2: error: ld returned 1 exit status
```
