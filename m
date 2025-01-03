From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fpc-3.2.2 - darwin, but only in CI?
Date: Fri, 03 Jan 2025 17:27:14 +0000
Message-ID: <358328.c2569576837@nixpkgs.nixlore.dev>
In-Reply-To: <358328@nixpkgs.nixlore.dev>
References: <358328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358328#issuecomment-2569576837
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fpc` is failing differently now. Ever since the Clang 19 switchover, it's been getting:

```
[…]
rtl-objpas/units/x86_64-darwin/rtti.s:12:1: error: non-private labels cannot appear between .cfi_startproc / .cfi_endproc pairs
_$RTTI$_Lj102:
^
rtl-objpas/units/x86_64-darwin/rtti.s:6:1: error: previous .cfi_startproc was here
.cfi_startproc
^

The installer encountered the following error:
Compilation of "BuildUnit_rtl_objpas.pp" failed
make[3]: *** [Makefile:1723: smart] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/packages'
make[2]: *** [Makefile:2682: packages_smart] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc'
make[1]: *** [Makefile:2837: build-stamp.x86_64-darwin] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc'
make: *** [Makefile:2306: fpcsrc/build-stamp.x86_64-darwin] Error 2
```

both locally and on GitHub Actions.

[Downgrading it to a Clang 17 `stdenv` gets it building again for now.](https://github.com/Rhys-T/nur-packages/blob/4d3c354f8a2f40959a2f6aac2199f5b3b7ebb594/default.nix#L154-L157) There are also a couple of upstream issues that seem to be related:

- [Issue #41045 — Unable to install FPC Trunk on MacOS Sequoia using FPCUpdeluxe](https://gitlab.com/freepascal.org/fpc/source/-/issues/41045)
-  [Merge request !887 — rtti unit: remove global label from assembler routines](https://gitlab.com/freepascal.org/fpc/source/-/merge_requests/887)
