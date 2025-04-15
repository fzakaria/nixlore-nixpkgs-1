From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Tue, 15 Apr 2025 15:40:45 +0000
Message-ID: <398702.c2806386286@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2806386286
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding in `tcl` gets to the next error:

```
       > x86_64-unknown-linux-musl-gcc -pipe -m64 -O2 -fomit-frame-pointer -DNDEBUG -Wall -fPIC   -shared   -o libitcl4.3.0.so itcl2TclOO.o itclBase.o itclBuiltin.o itclClass.o itclCmd.o itclEnsemble.o itclHelpers.o itclInfo.o itclLinkage.o itclMethod.o itclObject.o itclParse.o itclStubs.o itclStubInit.o itclResolve.o itclTclIntStubsFcn.o itclUtil.o itclMigrate2TclCore.o itclTestRegisterC.o  -L/build/tcl8.6.15/unix -ltclstub8.6
       > /nix/store/d57vggzgdwhq8xpll7sxa8561rpkc6an-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/lhb8vnplawwll6balhf2xbc1rbs0h0mp-x86_64-unknown-linux-musl-gcc-14.2.1.20250322/lib/gcc/x86_64-unknown-linux-musl/14.2.1/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
       > /nix/store/d57vggzgdwhq8xpll7sxa8561rpkc6an-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:293: libitcl4.3.0.so] Error 1
       > make[1]: Leaving directory '/build/tcl8.6.15/unix/pkgs/itcl4.3.0'
       > make: *** [Makefile:1748: packages] Error 2
```
