From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.rocgdb: Ensure build with AMDPGU support, plus various improvements
Date: Tue, 07 May 2024 11:18:17 +0000
Message-ID: <309654.c2098167749@nixpkgs.nixlore.dev>
In-Reply-To: <309654@nixpkgs.nixlore.dev>
References: <309654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309654#issuecomment-2098167749
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the review.

> I cannot really tell why rocgdb depends on mpfr and sourceHighlight, on the other hand those packages seem relatively harmless, so I am unsure if the question is worth asking.

Those are valid questions!  Here are some elements of response:

- Regarding `mprf, GDB can use that when evaluating user expression.  This is not a strict requirement of rocgdb-6.0 (based on GDB-13), it is just an optional dependency at this point.  However, starting rocgdb-6.1 (based on GDB-14) mpfr became a required dependency, so I have added it to help future upgrades.   I could remove that part from the patch / move it to a dedicated patch if you prefer.
- sourceHighlight is an optional dependency GDB can used to do syntax highlighting when showing source code.  Similarly, it can be moved to a dedicated patch.

> Some due diligence questions that come to mind would be:
> Are you aware of any functionality we are losing by not building other components?

Basically: none.  The other components that would be installed are usual GNU toolchain components (the `ld` linker, the `as` assembler, various binutils such as `strings` `objcopy` `objdump`, profiling tools such as `gprofng`…).  They happen to live in the same source repository as GDB, so they are present in the ROCgdb downstream tree, but are not used in the ROCm toolchain. If required, all of those tools can be available via dedicated packages.  The current package for rocgdb contains:
```
ls /nix/store/xpfdz5lw0x9bhwzi8v58605y9gyvl6qr-rocgdb-6.0.2/bin/
addr2line  gcore          gp-collect-app   gprofng  objdump  strip
ar         gdb            gp-display-html  ld       ranlib
as         gdb-add-index  gp-display-src   ld.bfd   readelf
c++filt    gdbserver      gp-display-text  nm       size
elfedit    gp-archive     gprof            objcopy  strings
```
Most of those tools can’t really deal with rocm object codes anyway (no disassembler support for amdgcn), one would need to use `lld`, `llvm-objdump`, `llvm-dwarfdump` to handle the binaries.  So 1) those are not "GDB tools" and 2) do not provide much for rocm debugging.

The last element to discuss would be `gdbserver`.  This is a GDB related tool used for remote debugging, but as of today it is not able to do GPU debugging.  That might come in the future, but is not supported yet.

> What functionality does the AMDGPU target for GDB that gets added here enable?

It allows to debug code running on AMDGPU devices.  Without that, ROCgdb can only debug code running on the CPU, so it is basically `pkgs.gdb`.

> ## About the license information
>
> I see that you have corrected the license for the package to GPLv3+.
>
>>       Those patches also adjust the ROCgdb license to GPLv3+.
>
> What do you mean by that?
>
> Is the applicable license GPLv3+, because that is how GDB and the extensions by AMD are licensed, and the GPLv2 and BSD3 > licenses are irrelevant because they apply to other components that live in the same repo, but are not built and therefore are not > part of the build output?

I am not 100% of the licensing for all the code living in the binutils-gdb repo, but the GDB part (as well as the AMD extensions) are GPL3 or above:
```
$ ~/nixpkgs/result/bin/rocgdb -version
GNU gdb (GDB) 13.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
```This is consistent with the licensing information for [`pkgs.gdb`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/gdb/default.nix#L153) (and [`pkgs.binutils`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/binutils/default.nix#L265)):
