From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib25519: init at 20240321
Date: Thu, 13 Jun 2024 20:08:11 +0000
Message-ID: <319618.c2166677232@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618#issuecomment-2166677232
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successful build and test logs for aarch64-linux:
```
[root@builder-arm-1:/home/kiike/.cache/nixpkgs-review/pr-319618-1/nixpkgs]# nix-build -A lib25519
these 2 derivations will be built:
  /nix/store/ayffw9prmy7snrvcm58i13kw107skmvp-source.drv
  /nix/store/slq0qxkyxmws9rj6jalnmwa8zxpky9q6-lib25519-20240321.drv
building '/nix/store/ayffw9prmy7snrvcm58i13kw107skmvp-source.drv'...
trying https://lib25519.cr.yp.to/lib25519-20240321.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4907k    0 4907k    0     0  2514k      0 --:--:--  0:00:01 --:--:-- 2513k
unpacking source archive /build/lib25519-20240321.tar.gz
building '/nix/store/slq0qxkyxmws9rj6jalnmwa8zxpky9q6-lib25519-20240321.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/x33wik06szi1xdxyxh5swqsq6q8pjdn4-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in configure
configure: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
patching script interpreter paths in scripts-build
scripts-build/staticlib: interpreter directive changed from "#!/bin/sh" to "/nix/store/gwqh47kdw6y1gv7mfwy0y00s692bs90f-bash-5.2p26/bin/sh"
scripts-build/usedimplementations: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/checkinsns: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/ofiles: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/dispatch: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/selected: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/install: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/result-impl: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/compile: interpreter directive changed from "#!/bin/sh" to "/nix/store/gwqh47kdw6y1gv7mfwy0y00s692bs90f-bash-5.2p26/bin/sh"
scripts-build/checknamespace: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/compiledimplementations: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/q3x28mimkawkdjlvd78jxv3s0fk25vz8-python3-3.11.9/bin/python3"
scripts-build/sharedlib: interpreter directive changed from "#!/bin/sh" to "/nix/store/gwqh47kdw6y1gv7mfwy0y00s692bs90f-bash-5.2p26/bin/sh"
scripts-build/compiledefault: interpreter directive changed from "#!/bin/sh" to "/nix/store/gwqh47kdw6y1gv7mfwy0y00s692bs90f-bash-5.2p26/bin/sh"
patching script interpreter paths in ./configure
configure flags: --prefix=/nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321
./configure --prefix=/nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321 --host=arm64 --clean --trim --tryifunc --nodarwin
using default compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
skipping default compiler clang -Wall -fPIC -fwrapv -Qunused-arguments -O2
abbreviating C0 = default gcc -Wall -fPIC -fwrapv -O2
configure done
Running phase: buildPhase
build flags: SHELL=/nix/store/gwqh47kdw6y1gv7mfwy0y00s692bs90f-bash-5.2p26/bin/bash
cd build && make
make[1]: Entering directory '/build/source/build'
cd arm64 && make
make[2]: Entering directory '/build/source/build/arm64'
scripts/compile verify/32/ref/C0 verify c lib25519
touch verify/32/ref/C0/allcompiled
scripts/checknamespace lib25519 verify/32/ref/C0
scripts/checkinsns arm64 verify/32/ref/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat verify/32/ref/C0/result-namespace verify/32/ref/C0/result-insns verify/32/ref/C0/result-compile-verify > verify/32/ref/C0/result
scripts/compile hashblocks/sha512/compact/C0 blocks c lib25519
touch hashblocks/sha512/compact/C0/allcompiled
scripts/checknamespace lib25519 hashblocks/sha512/compact/C0
scripts/checkinsns arm64 hashblocks/sha512/compact/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hashblocks/sha512/compact/C0/result-namespace hashblocks/sha512/compact/C0/result-insns hashblocks/sha512/compact/C0/result-compile-blocks > hashblocks/sha512/compact/C0/result
scripts/compile hashblocks/sha512/compact2/C0 blocks c lib25519
touch hashblocks/sha512/compact2/C0/allcompiled
scripts/checknamespace lib25519 hashblocks/sha512/compact2/C0
scripts/checkinsns arm64 hashblocks/sha512/compact2/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hashblocks/sha512/compact2/C0/result-namespace hashblocks/sha512/compact2/C0/result-insns hashblocks/sha512/compact2/C0/result-compile-blocks > hashblocks/sha512/compact2/C0/result
scripts/compile hashblocks/sha512/compact3/C0 blocks c lib25519
touch hashblocks/sha512/compact3/C0/allcompiled
scripts/checknamespace lib25519 hashblocks/sha512/compact3/C0
scripts/checkinsns arm64 hashblocks/sha512/compact3/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hashblocks/sha512/compact3/C0/result-namespace hashblocks/sha512/compact3/C0/result-insns hashblocks/sha512/compact3/C0/result-compile-blocks > hashblocks/sha512/compact3/C0/result
scripts/compile hashblocks/sha512/compact4/C0 blocks c lib25519
touch hashblocks/sha512/compact4/C0/allcompiled
scripts/checknamespace lib25519 hashblocks/sha512/compact4/C0
scripts/checkinsns arm64 hashblocks/sha512/compact4/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hashblocks/sha512/compact4/C0/result-namespace hashblocks/sha512/compact4/C0/result-insns hashblocks/sha512/compact4/C0/result-compile-blocks > hashblocks/sha512/compact4/C0/result
scripts/compile hashblocks/sha512/inplace/C0 blocks c lib25519
touch hashblocks/sha512/inplace/C0/allcompiled
scripts/checknamespace lib25519 hashblocks/sha512/inplace/C0
scripts/checkinsns arm64 hashblocks/sha512/inplace/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hashblocks/sha512/inplace/C0/result-namespace hashblocks/sha512/inplace/C0/result-insns hashblocks/sha512/inplace/C0/result-compile-blocks > hashblocks/sha512/inplace/C0/result
scripts/compile hashblocks/sha512/ref/C0 blocks c lib25519
touch hashblocks/sha512/ref/C0/allcompiled
scripts/checknamespace lib25519 hashblocks/sha512/ref/C0
scripts/checkinsns arm64 hashblocks/sha512/ref/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hashblocks/sha512/ref/C0/result-namespace hashblocks/sha512/ref/C0/result-insns hashblocks/sha512/ref/C0/result-compile-blocks > hashblocks/sha512/ref/C0/result
scripts/compile hashblocks/sha512/wflip/C0 constants c lib25519
scripts/compile hashblocks/sha512/wflip/C0 inner c lib25519
touch hashblocks/sha512/wflip/C0/allcompiled
scripts/checknamespace lib25519 hashblocks/sha512/wflip/C0
scripts/checkinsns arm64 hashblocks/sha512/wflip/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hashblocks/sha512/wflip/C0/result-namespace hashblocks/sha512/wflip/C0/result-insns hashblocks/sha512/wflip/C0/result-compile-constants hashblocks/sha512/wflip/C0/result-compile-inner > hashblocks/sha512/wflip/C0/result
scripts/compile hash/sha512/ref/C0 hash c lib25519
touch hash/sha512/ref/C0/allcompiled
scripts/checknamespace lib25519 hash/sha512/ref/C0
scripts/checkinsns arm64 hash/sha512/ref/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat hash/sha512/ref/C0/result-namespace hash/sha512/ref/C0/result-insns hash/sha512/ref/C0/result-compile-hash > hash/sha512/ref/C0/result
scripts/compile pow/inv25519/arm64-maa4-intmul/C0 api c lib25519
scripts/compile pow/inv25519/arm64-maa4-intmul/C0 fe25519_invert c lib25519
scripts/compile pow/inv25519/arm64-maa4-intmul/C0 fe25519_pack c lib25519
scripts/compile pow/inv25519/arm64-maa4-intmul/shared fe25519_freeze S lib25519
scripts/compile pow/inv25519/arm64-maa4-intmul/shared fe25519_mul S lib25519
scripts/compile pow/inv25519/arm64-maa4-intmul/shared fe25519_nsquare S lib25519
scripts/compile pow/inv25519/arm64-maa4-intmul/shared fe25519_square S lib25519
touch pow/inv25519/arm64-maa4-intmul/shared/allcompiled
scripts/compile unified/fe25519unpackc/1/C0 fe25519_unpack c lib25519
touch unified/fe25519unpackc/1/C0/allcompiled
touch pow/inv25519/arm64-maa4-intmul/C0/allcompiled
scripts/checknamespace lib25519 pow/inv25519/arm64-maa4-intmul/C0
scripts/checkinsns arm64 pow/inv25519/arm64-maa4-intmul/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat pow/inv25519/arm64-maa4-intmul/C0/result-namespace pow/inv25519/arm64-maa4-intmul/C0/result-insns pow/inv25519/arm64-maa4-intmul/C0/result-compile-api pow/inv25519/arm64-maa4-intmul/C0/result-compile-fe25519_invert pow/inv25519/arm64-maa4-intmul/C0/result-compile-fe25519_pack > pow/inv25519/arm64-maa4-intmul/C0/result
scripts/compile pow/inv25519/arm64-maa4-redmul/C0 api c lib25519
scripts/compile pow/inv25519/arm64-maa4-redmul/C0 fe25519_invert c lib25519
scripts/compile pow/inv25519/arm64-maa4-redmul/C0 fe25519_pack c lib25519
scripts/compile pow/inv25519/arm64-maa4-redmul/shared fe25519_freeze S lib25519
scripts/compile pow/inv25519/arm64-maa4-redmul/shared fe25519_mul S lib25519
scripts/compile pow/inv25519/arm64-maa4-redmul/shared fe25519_nsquare S lib25519
scripts/compile pow/inv25519/arm64-maa4-redmul/shared fe25519_square S lib25519
touch pow/inv25519/arm64-maa4-redmul/shared/allcompiled
touch pow/inv25519/arm64-maa4-redmul/C0/allcompiled
scripts/checknamespace lib25519 pow/inv25519/arm64-maa4-redmul/C0
scripts/checkinsns arm64 pow/inv25519/arm64-maa4-redmul/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat pow/inv25519/arm64-maa4-redmul/C0/result-namespace pow/inv25519/arm64-maa4-redmul/C0/result-insns pow/inv25519/arm64-maa4-redmul/C0/result-compile-api pow/inv25519/arm64-maa4-redmul/C0/result-compile-fe25519_invert pow/inv25519/arm64-maa4-redmul/C0/result-compile-fe25519_pack > pow/inv25519/arm64-maa4-redmul/C0/result
scripts/compile pow/inv25519/donna_c64/C0 pow c lib25519
touch pow/inv25519/donna_c64/C0/allcompiled
scripts/checknamespace lib25519 pow/inv25519/donna_c64/C0
scripts/checkinsns arm64 pow/inv25519/donna_c64/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat pow/inv25519/donna_c64/C0/result-namespace pow/inv25519/donna_c64/C0/result-insns pow/inv25519/donna_c64/C0/result-compile-pow > pow/inv25519/donna_c64/C0/result
scripts/compile pow/inv25519/ref10/C0 api c lib25519
scripts/compile pow/inv25519/ref10/C0 fe_invert c lib25519
scripts/compile unified/fefrombytesc/1/C0 fe_frombytes c lib25519
touch unified/fefrombytesc/1/C0/allcompiled
scripts/compile unified/femulc/1/C0 fe_mul c lib25519
touch unified/femulc/1/C0/allcompiled
scripts/compile unified/fesqc/1/C0 fe_sq c lib25519
touch unified/fesqc/1/C0/allcompiled
scripts/compile unified/fetobytesc/1/C0 fe_tobytes c lib25519
touch unified/fetobytesc/1/C0/allcompiled
touch pow/inv25519/ref10/C0/allcompiled
scripts/checknamespace lib25519 pow/inv25519/ref10/C0
scripts/checkinsns arm64 pow/inv25519/ref10/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat pow/inv25519/ref10/C0/result-namespace pow/inv25519/ref10/C0/result-insns pow/inv25519/ref10/C0/result-compile-api pow/inv25519/ref10/C0/result-compile-fe_invert > pow/inv25519/ref10/C0/result
scripts/compile powbatch/inv25519/ref10/C0 api c lib25519
scripts/compile powbatch/inv25519/ref10/C0 fe_frombytes c lib25519
scripts/compile powbatch/inv25519/ref10/C0 fe_isnonzero c lib25519
scripts/compile powbatch/inv25519/ref10/C0 fe_mul c lib25519
scripts/compile powbatch/inv25519/ref10/C0 fe_tobytes c lib25519
scripts/compile unified/fe0c/1/C0 fe_0 c lib25519
touch unified/fe0c/1/C0/allcompiled
scripts/compile unified/fe1c/1/C0 fe_1 c lib25519
touch unified/fe1c/1/C0/allcompiled
scripts/compile unified/fecmovc/1/C0 fe_cmov c lib25519
touch unified/fecmovc/1/C0/allcompiled
touch powbatch/inv25519/ref10/C0/allcompiled
scripts/checknamespace lib25519 powbatch/inv25519/ref10/C0
scripts/checkinsns arm64 powbatch/inv25519/ref10/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat powbatch/inv25519/ref10/C0/result-namespace powbatch/inv25519/ref10/C0/result-insns powbatch/inv25519/ref10/C0/result-compile-api powbatch/inv25519/ref10/C0/result-compile-fe_frombytes powbatch/inv25519/ref10/C0/result-compile-fe_isnonzero powbatch/inv25519/ref10/C0/result-compile-fe_mul powbatch/inv25519/ref10/C0/result-compile-fe_tobytes > powbatch/inv25519/ref10/C0/result
scripts/compile powbatch/inv25519/simple/C0 powbatch c lib25519
touch powbatch/inv25519/simple/C0/allcompiled
scripts/checknamespace lib25519 powbatch/inv25519/simple/C0
scripts/checkinsns arm64 powbatch/inv25519/simple/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat powbatch/inv25519/simple/C0/result-namespace powbatch/inv25519/simple/C0/result-insns powbatch/inv25519/simple/C0/result-compile-powbatch > powbatch/inv25519/simple/C0/result
scripts/compile nP/montgomery25519/arm64-maa4-intmul/C0 fe25519_invert c lib25519
scripts/compile nP/montgomery25519/arm64-maa4-intmul/C0 fe25519_pack c lib25519
scripts/compile nP/montgomery25519/arm64-maa4-intmul/C0 mont25519 c lib25519
scripts/compile nP/montgomery25519/arm64-maa4-intmul/shared fe25519_freeze S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-intmul/shared fe25519_mul S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-intmul/shared fe25519_nsquare S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-intmul/shared fe25519_square S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-intmul/shared mladder S lib25519
touch nP/montgomery25519/arm64-maa4-intmul/shared/allcompiled
scripts/compile unified/fe25519unpackc/2/C0 fe25519_unpack c lib25519
touch unified/fe25519unpackc/2/C0/allcompiled
touch nP/montgomery25519/arm64-maa4-intmul/C0/allcompiled
scripts/checknamespace lib25519 nP/montgomery25519/arm64-maa4-intmul/C0
scripts/checkinsns arm64 nP/montgomery25519/arm64-maa4-intmul/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nP/montgomery25519/arm64-maa4-intmul/C0/result-namespace nP/montgomery25519/arm64-maa4-intmul/C0/result-insns nP/montgomery25519/arm64-maa4-intmul/C0/result-compile-fe25519_invert nP/montgomery25519/arm64-maa4-intmul/C0/result-compile-fe25519_pack nP/montgomery25519/arm64-maa4-intmul/C0/result-compile-mont25519 > nP/montgomery25519/arm64-maa4-intmul/C0/result
scripts/compile nP/montgomery25519/arm64-maa4-redmul/C0 fe25519_invert c lib25519
scripts/compile nP/montgomery25519/arm64-maa4-redmul/C0 fe25519_pack c lib25519
scripts/compile nP/montgomery25519/arm64-maa4-redmul/C0 mont25519 c lib25519
scripts/compile nP/montgomery25519/arm64-maa4-redmul/shared fe25519_freeze S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-redmul/shared fe25519_mul S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-redmul/shared fe25519_nsquare S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-redmul/shared fe25519_square S lib25519
scripts/compile nP/montgomery25519/arm64-maa4-redmul/shared mladder S lib25519
touch nP/montgomery25519/arm64-maa4-redmul/shared/allcompiled
touch nP/montgomery25519/arm64-maa4-redmul/C0/allcompiled
scripts/checknamespace lib25519 nP/montgomery25519/arm64-maa4-redmul/C0
scripts/checkinsns arm64 nP/montgomery25519/arm64-maa4-redmul/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nP/montgomery25519/arm64-maa4-redmul/C0/result-namespace nP/montgomery25519/arm64-maa4-redmul/C0/result-insns nP/montgomery25519/arm64-maa4-redmul/C0/result-compile-fe25519_invert nP/montgomery25519/arm64-maa4-redmul/C0/result-compile-fe25519_pack nP/montgomery25519/arm64-maa4-redmul/C0/result-compile-mont25519 > nP/montgomery25519/arm64-maa4-redmul/C0/result
scripts/compile nP/montgomery25519/donna_c64/C0 smult c lib25519
touch nP/montgomery25519/donna_c64/C0/allcompiled
scripts/checknamespace lib25519 nP/montgomery25519/donna_c64/C0
scripts/checkinsns arm64 nP/montgomery25519/donna_c64/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nP/montgomery25519/donna_c64/C0/result-namespace nP/montgomery25519/donna_c64/C0/result-insns nP/montgomery25519/donna_c64/C0/result-compile-smult > nP/montgomery25519/donna_c64/C0/result
scripts/compile nP/montgomery25519/ref10/C0 fe_0 c lib25519
scripts/compile nP/montgomery25519/ref10/C0 fe_1 c lib25519
scripts/compile nP/montgomery25519/ref10/C0 fe_add c lib25519
scripts/compile nP/montgomery25519/ref10/C0 fe_copy c lib25519
scripts/compile nP/montgomery25519/ref10/C0 fe_cswap c lib25519
scripts/compile nP/montgomery25519/ref10/C0 fe_invert c lib25519
scripts/compile nP/montgomery25519/ref10/C0 fe_mul121666 c lib25519
scripts/compile nP/montgomery25519/ref10/C0 fe_sub c lib25519
scripts/compile nP/montgomery25519/ref10/C0 scalarmult c lib25519
touch nP/montgomery25519/ref10/C0/allcompiled
scripts/checknamespace lib25519 nP/montgomery25519/ref10/C0
scripts/checkinsns arm64 nP/montgomery25519/ref10/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nP/montgomery25519/ref10/C0/result-namespace nP/montgomery25519/ref10/C0/result-insns nP/montgomery25519/ref10/C0/result-compile-fe_0 nP/montgomery25519/ref10/C0/result-compile-fe_1 nP/montgomery25519/ref10/C0/result-compile-fe_add nP/montgomery25519/ref10/C0/result-compile-fe_copy nP/montgomery25519/ref10/C0/result-compile-fe_cswap nP/montgomery25519/ref10/C0/result-compile-fe_invert nP/montgomery25519/ref10/C0/result-compile-fe_mul121666 nP/montgomery25519/ref10/C0/result-compile-fe_sub nP/montgomery25519/ref10/C0/result-compile-scalarmult > nP/montgomery25519/ref10/C0/result
scripts/compile nPbatch/montgomery25519/ref/C0 nPbatch c lib25519
touch nPbatch/montgomery25519/ref/C0/allcompiled
scripts/checknamespace lib25519 nPbatch/montgomery25519/ref/C0
scripts/checkinsns arm64 nPbatch/montgomery25519/ref/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nPbatch/montgomery25519/ref/C0/result-namespace nPbatch/montgomery25519/ref/C0/result-insns nPbatch/montgomery25519/ref/C0/result-compile-nPbatch > nPbatch/montgomery25519/ref/C0/result
scripts/compile nG/merged25519/arm64-maa4-intmul/C0 fe25519_getparity c lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/C0 fe25519_invert c lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/C0 fe25519_pack c lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/C0 ge25519_scalarmult_base c lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/C0 nG c lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/shared fe25519_add S lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/shared fe25519_freeze S lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/shared fe25519_mul S lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/shared fe25519_nsquare S lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/shared fe25519_square S lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/shared fe25519_sub S lib25519
scripts/compile nG/merged25519/arm64-maa4-intmul/shared ge25519_base S lib25519
touch nG/merged25519/arm64-maa4-intmul/shared/allcompiled
scripts/compile unified/sharedbasedatac/1/shared shared-base-data c lib25519
touch unified/sharedbasedatac/1/shared/allcompiled
scripts/compile unified/fe25519cmovc/1/C0 fe25519_cmov c lib25519
touch unified/fe25519cmovc/1/C0/allcompiled
scripts/compile unified/sc25519from32bytesc/1/C0 sc25519_from32bytes c lib25519
touch unified/sc25519from32bytesc/1/C0/allcompiled
scripts/compile unified/sc25519window4c/1/C0 sc25519_window4 c lib25519
touch unified/sc25519window4c/1/C0/allcompiled
touch nG/merged25519/arm64-maa4-intmul/C0/allcompiled
scripts/checknamespace lib25519 nG/merged25519/arm64-maa4-intmul/C0
scripts/checkinsns arm64 nG/merged25519/arm64-maa4-intmul/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nG/merged25519/arm64-maa4-intmul/C0/result-namespace nG/merged25519/arm64-maa4-intmul/C0/result-insns nG/merged25519/arm64-maa4-intmul/C0/result-compile-fe25519_getparity nG/merged25519/arm64-maa4-intmul/C0/result-compile-fe25519_invert nG/merged25519/arm64-maa4-intmul/C0/result-compile-fe25519_pack nG/merged25519/arm64-maa4-intmul/C0/result-compile-ge25519_scalarmult_base nG/merged25519/arm64-maa4-intmul/C0/result-compile-nG > nG/merged25519/arm64-maa4-intmul/C0/result
scripts/compile nG/merged25519/arm64-maa4-redmul/C0 fe25519_getparity c lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/C0 fe25519_invert c lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/C0 fe25519_pack c lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/C0 ge25519_scalarmult_base c lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/C0 nG c lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/shared fe25519_add S lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/shared fe25519_freeze S lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/shared fe25519_mul S lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/shared fe25519_nsquare S lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/shared fe25519_square S lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/shared fe25519_sub S lib25519
scripts/compile nG/merged25519/arm64-maa4-redmul/shared ge25519_base S lib25519
touch nG/merged25519/arm64-maa4-redmul/shared/allcompiled
touch nG/merged25519/arm64-maa4-redmul/C0/allcompiled
scripts/checknamespace lib25519 nG/merged25519/arm64-maa4-redmul/C0
scripts/checkinsns arm64 nG/merged25519/arm64-maa4-redmul/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nG/merged25519/arm64-maa4-redmul/C0/result-namespace nG/merged25519/arm64-maa4-redmul/C0/result-insns nG/merged25519/arm64-maa4-redmul/C0/result-compile-fe25519_getparity nG/merged25519/arm64-maa4-redmul/C0/result-compile-fe25519_invert nG/merged25519/arm64-maa4-redmul/C0/result-compile-fe25519_pack nG/merged25519/arm64-maa4-redmul/C0/result-compile-ge25519_scalarmult_base nG/merged25519/arm64-maa4-redmul/C0/result-compile-nG > nG/merged25519/arm64-maa4-redmul/C0/result
scripts/compile nG/merged25519/ref10/C0 ge_p3_0 c lib25519
scripts/compile nG/merged25519/ref10/C0 ge_precomp_0 c lib25519
scripts/compile nG/merged25519/ref10/C0 ge_scalarmult_base c lib25519
scripts/compile nG/merged25519/ref10/C0 nG c lib25519
scripts/compile nG/merged25519/ref10/shared shared-base c lib25519
touch nG/merged25519/ref10/shared/allcompiled
scripts/compile unified/feaddc/1/C0 fe_add c lib25519
touch unified/feaddc/1/C0/allcompiled
scripts/compile unified/fecopyc/1/C0 fe_copy c lib25519
touch unified/fecopyc/1/C0/allcompiled
scripts/compile unified/fefrombytesc/2/C0 fe_frombytes c lib25519
touch unified/fefrombytesc/2/C0/allcompiled
scripts/compile unified/feinvertc/1/C0 fe_invert c lib25519
touch unified/feinvertc/1/C0/allcompiled
scripts/compile unified/feisnegativec/1/C0 fe_isnegative c lib25519
touch unified/feisnegativec/1/C0/allcompiled
scripts/compile unified/femulc/2/C0 fe_mul c lib25519
touch unified/femulc/2/C0/allcompiled
scripts/compile unified/fenegc/1/C0 fe_neg c lib25519
touch unified/fenegc/1/C0/allcompiled
scripts/compile unified/fesqc/2/C0 fe_sq c lib25519
touch unified/fesqc/2/C0/allcompiled
scripts/compile unified/fesq2c/1/C0 fe_sq2 c lib25519
touch unified/fesq2c/1/C0/allcompiled
scripts/compile unified/fesubc/1/C0 fe_sub c lib25519
touch unified/fesubc/1/C0/allcompiled
scripts/compile unified/fetobytesc/2/C0 fe_tobytes c lib25519
touch unified/fetobytesc/2/C0/allcompiled
scripts/compile unified/gemaddc/1/C0 ge_madd c lib25519
touch unified/gemaddc/1/C0/allcompiled
scripts/compile unified/gep1p1top2c/1/C0 ge_p1p1_to_p2 c lib25519
touch unified/gep1p1top2c/1/C0/allcompiled
scripts/compile unified/gep1p1top3c/1/C0 ge_p1p1_to_p3 c lib25519
touch unified/gep1p1top3c/1/C0/allcompiled
scripts/compile unified/gep2dblc/1/C0 ge_p2_dbl c lib25519
touch unified/gep2dblc/1/C0/allcompiled
scripts/compile unified/gep3dblc/1/C0 ge_p3_dbl c lib25519
touch unified/gep3dblc/1/C0/allcompiled
scripts/compile unified/gep3top2c/1/C0 ge_p3_to_p2 c lib25519
touch unified/gep3top2c/1/C0/allcompiled
touch nG/merged25519/ref10/C0/allcompiled
scripts/checknamespace lib25519 nG/merged25519/ref10/C0
scripts/checkinsns arm64 nG/merged25519/ref10/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nG/merged25519/ref10/C0/result-namespace nG/merged25519/ref10/C0/result-insns nG/merged25519/ref10/C0/result-compile-ge_p3_0 nG/merged25519/ref10/C0/result-compile-ge_precomp_0 nG/merged25519/ref10/C0/result-compile-ge_scalarmult_base nG/merged25519/ref10/C0/result-compile-nG > nG/merged25519/ref10/C0/result
scripts/compile nG/montgomery25519/ref/C0 base c lib25519
touch nG/montgomery25519/ref/C0/allcompiled
scripts/checknamespace lib25519 nG/montgomery25519/ref/C0
scripts/checkinsns arm64 nG/montgomery25519/ref/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nG/montgomery25519/ref/C0/result-namespace nG/montgomery25519/ref/C0/result-insns nG/montgomery25519/ref/C0/result-compile-base > nG/montgomery25519/ref/C0/result
scripts/compile nG/montgomery25519/usemerged/C0 base c lib25519
touch nG/montgomery25519/usemerged/C0/allcompiled
scripts/checknamespace lib25519 nG/montgomery25519/usemerged/C0
scripts/checkinsns arm64 nG/montgomery25519/usemerged/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat nG/montgomery25519/usemerged/C0/result-namespace nG/montgomery25519/usemerged/C0/result-insns nG/montgomery25519/usemerged/C0/result-compile-base > nG/montgomery25519/usemerged/C0/result
scripts/compile mGnP/ed25519/ref10/C0 ge_double_scalarmult c lib25519
scripts/compile mGnP/ed25519/ref10/C0 ge_frombytes c lib25519
scripts/compile mGnP/ed25519/ref10/C0 ge_msub c lib25519
scripts/compile mGnP/ed25519/ref10/C0 ge_p2_0 c lib25519
scripts/compile mGnP/ed25519/ref10/C0 mGnP c lib25519
scripts/compile mGnP/ed25519/ref10/shared shared-Bi c lib25519
touch mGnP/ed25519/ref10/shared/allcompiled
scripts/compile unified/feisnonzeroc/1/C0 fe_isnonzero c lib25519
touch unified/feisnonzeroc/1/C0/allcompiled
scripts/compile unified/fepow22523c/1/C0 fe_pow22523 c lib25519
touch unified/fepow22523c/1/C0/allcompiled
scripts/compile unified/geaddc/1/C0 ge_add c lib25519
touch unified/geaddc/1/C0/allcompiled
scripts/compile unified/gep3tocachedc/1/C0 ge_p3_to_cached c lib25519
touch unified/gep3tocachedc/1/C0/allcompiled
scripts/compile unified/gesubc/1/C0 ge_sub c lib25519
touch unified/gesubc/1/C0/allcompiled
scripts/compile unified/getobytesc/1/C0 ge_tobytes c lib25519
touch unified/getobytesc/1/C0/allcompiled
scripts/compile unified/screducec/1/C0 sc_reduce c lib25519
touch unified/screducec/1/C0/allcompiled
touch mGnP/ed25519/ref10/C0/allcompiled
scripts/checknamespace lib25519 mGnP/ed25519/ref10/C0
scripts/checkinsns arm64 mGnP/ed25519/ref10/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat mGnP/ed25519/ref10/C0/result-namespace mGnP/ed25519/ref10/C0/result-insns mGnP/ed25519/ref10/C0/result-compile-ge_double_scalarmult mGnP/ed25519/ref10/C0/result-compile-ge_frombytes mGnP/ed25519/ref10/C0/result-compile-ge_msub mGnP/ed25519/ref10/C0/result-compile-ge_p2_0 mGnP/ed25519/ref10/C0/result-compile-mGnP > mGnP/ed25519/ref10/C0/result
scripts/compile multiscalar/ed25519/ref10/C0 ge_frombytes c lib25519
scripts/compile multiscalar/ed25519/ref10/C0 ge_p1p1_0 c lib25519
scripts/compile multiscalar/ed25519/ref10/C0 multiscalar c lib25519
scripts/compile multiscalar/ed25519/ref10/C0 sc_reduce c lib25519
touch multiscalar/ed25519/ref10/C0/allcompiled
scripts/checknamespace lib25519 multiscalar/ed25519/ref10/C0
scripts/checkinsns arm64 multiscalar/ed25519/ref10/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat multiscalar/ed25519/ref10/C0/result-namespace multiscalar/ed25519/ref10/C0/result-insns multiscalar/ed25519/ref10/C0/result-compile-ge_frombytes multiscalar/ed25519/ref10/C0/result-compile-ge_p1p1_0 multiscalar/ed25519/ref10/C0/result-compile-multiscalar multiscalar/ed25519/ref10/C0/result-compile-sc_reduce > multiscalar/ed25519/ref10/C0/result
scripts/compile dh/x25519/wrapper/C0 dh c lib25519
scripts/compile dh/x25519/wrapper/C0 keypair c lib25519
touch dh/x25519/wrapper/C0/allcompiled
scripts/checknamespace lib25519 dh/x25519/wrapper/C0
scripts/checkinsns arm64 dh/x25519/wrapper/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat dh/x25519/wrapper/C0/result-namespace dh/x25519/wrapper/C0/result-insns dh/x25519/wrapper/C0/result-compile-dh dh/x25519/wrapper/C0/result-compile-keypair > dh/x25519/wrapper/C0/result
scripts/compile sign/ed25519/ref10/C0 keypair c lib25519
scripts/compile sign/ed25519/ref10/C0 open c lib25519
scripts/compile sign/ed25519/ref10/C0 sc_muladd c lib25519
scripts/compile sign/ed25519/ref10/C0 sign c lib25519
touch sign/ed25519/ref10/C0/allcompiled
scripts/checknamespace lib25519 sign/ed25519/ref10/C0
scripts/checkinsns arm64 sign/ed25519/ref10/C0
warning: this script does not know how to check instruction-set extensions for arm64
cat sign/ed25519/ref10/C0/result-namespace sign/ed25519/ref10/C0/result-insns sign/ed25519/ref10/C0/result-compile-keypair sign/ed25519/ref10/C0/result-compile-open sign/ed25519/ref10/C0/result-compile-sc_muladd sign/ed25519/ref10/C0/result-compile-sign > sign/ed25519/ref10/C0/result
scripts/result-impl < opicdirs > result-impl
scripts/compiledimplementations < opicdirs > compiledimplementations
cat result-impl
----- Compilation notes
verify/32/ref/C0:
  this script does not know how to check instruction-set extensions for arm64
hashblocks/sha512/compact/C0:
  this script does not know how to check instruction-set extensions for arm64
hashblocks/sha512/compact2/C0:
  this script does not know how to check instruction-set extensions for arm64
hashblocks/sha512/compact3/C0:
  this script does not know how to check instruction-set extensions for arm64
hashblocks/sha512/compact4/C0:
  this script does not know how to check instruction-set extensions for arm64
hashblocks/sha512/inplace/C0:
  this script does not know how to check instruction-set extensions for arm64
hashblocks/sha512/ref/C0:
  this script does not know how to check instruction-set extensions for arm64
hashblocks/sha512/wflip/C0:
  this script does not know how to check instruction-set extensions for arm64
hash/sha512/ref/C0:
  this script does not know how to check instruction-set extensions for arm64
pow/inv25519/arm64-maa4-intmul/C0:
  this script does not know how to check instruction-set extensions for arm64
pow/inv25519/arm64-maa4-redmul/C0:
  this script does not know how to check instruction-set extensions for arm64
pow/inv25519/donna_c64/C0:
  this script does not know how to check instruction-set extensions for arm64
pow/inv25519/ref10/C0:
  this script does not know how to check instruction-set extensions for arm64
powbatch/inv25519/ref10/C0:
  this script does not know how to check instruction-set extensions for arm64
powbatch/inv25519/simple/C0:
  this script does not know how to check instruction-set extensions for arm64
nP/montgomery25519/arm64-maa4-intmul/C0:
  this script does not know how to check instruction-set extensions for arm64
nP/montgomery25519/arm64-maa4-redmul/C0:
  this script does not know how to check instruction-set extensions for arm64
nP/montgomery25519/donna_c64/C0:
  this script does not know how to check instruction-set extensions for arm64
nP/montgomery25519/ref10/C0:
  this script does not know how to check instruction-set extensions for arm64
nPbatch/montgomery25519/ref/C0:
  this script does not know how to check instruction-set extensions for arm64
nG/merged25519/arm64-maa4-intmul/C0:
  this script does not know how to check instruction-set extensions for arm64
nG/merged25519/arm64-maa4-redmul/C0:
  this script does not know how to check instruction-set extensions for arm64
nG/merged25519/ref10/C0:
  this script does not know how to check instruction-set extensions for arm64
nG/montgomery25519/ref/C0:
  this script does not know how to check instruction-set extensions for arm64
nG/montgomery25519/usemerged/C0:
  this script does not know how to check instruction-set extensions for arm64
mGnP/ed25519/ref10/C0:
  this script does not know how to check instruction-set extensions for arm64
multiscalar/ed25519/ref10/C0:
  this script does not know how to check instruction-set extensions for arm64
dh/x25519/wrapper/C0:
  this script does not know how to check instruction-set extensions for arm64
sign/ed25519/ref10/C0:
  this script does not know how to check instruction-set extensions for arm64
-----
scripts/selected verify 32 arm64 True < compiledimplementations > selected/verify_32
scripts/selected hashblocks sha512 arm64 True < compiledimplementations > selected/hashblocks_sha512
scripts/selected hash sha512 arm64 True < compiledimplementations > selected/hash_sha512
scripts/selected pow inv25519 arm64 True < compiledimplementations > selected/pow_inv25519
scripts/selected powbatch inv25519 arm64 True < compiledimplementations > selected/powbatch_inv25519
scripts/selected nP montgomery25519 arm64 True < compiledimplementations > selected/nP_montgomery25519
scripts/selected nPbatch montgomery25519 arm64 True < compiledimplementations > selected/nPbatch_montgomery25519
scripts/selected nG merged25519 arm64 True < compiledimplementations > selected/nG_merged25519
scripts/selected nG montgomery25519 arm64 True < compiledimplementations > selected/nG_montgomery25519
scripts/selected mGnP ed25519 arm64 True < compiledimplementations > selected/mGnP_ed25519
scripts/selected multiscalar ed25519 arm64 True < compiledimplementations > selected/multiscalar_ed25519
scripts/selected dh x25519 arm64 True < compiledimplementations > selected/dh_x25519
scripts/selected sign ed25519 arm64 True < compiledimplementations > selected/sign_ed25519
scripts/usedimplementations selected/verify_32 selected/hashblocks_sha512 selected/hash_sha512 selected/pow_inv25519 selected/powbatch_inv25519 selected/nP_montgomery25519 selected/nPbatch_montgomery25519 selected/nG_merged25519 selected/nG_montgomery25519 selected/mGnP_ed25519 selected/multiscalar_ed25519 selected/dh_x25519 selected/sign_ed25519 > usedimplementations
( cat usedimplementations; echo dispatch-auto; echo dispatch-manual; echo compilers; echo cpuid ) > odirs
dispatch/ifunc.do
scripts/dispatch auto verify 32 arm64 lib25519 < selected/verify_32 > dispatch-auto/verify_32.c
scripts/compiledefault dispatch-auto verify_32 c
scripts/dispatch auto hashblocks sha512 arm64 lib25519 < selected/hashblocks_sha512 > dispatch-auto/hashblocks_sha512.c
scripts/compiledefault dispatch-auto hashblocks_sha512 c
scripts/dispatch auto hash sha512 arm64 lib25519 < selected/hash_sha512 > dispatch-auto/hash_sha512.c
scripts/compiledefault dispatch-auto hash_sha512 c
scripts/dispatch auto pow inv25519 arm64 lib25519 < selected/pow_inv25519 > dispatch-auto/pow_inv25519.c
scripts/compiledefault dispatch-auto pow_inv25519 c
scripts/dispatch auto powbatch inv25519 arm64 lib25519 < selected/powbatch_inv25519 > dispatch-auto/powbatch_inv25519.c
scripts/compiledefault dispatch-auto powbatch_inv25519 c
scripts/dispatch auto nP montgomery25519 arm64 lib25519 < selected/nP_montgomery25519 > dispatch-auto/nP_montgomery25519.c
scripts/compiledefault dispatch-auto nP_montgomery25519 c
scripts/dispatch auto nPbatch montgomery25519 arm64 lib25519 < selected/nPbatch_montgomery25519 > dispatch-auto/nPbatch_montgomery25519.c
scripts/compiledefault dispatch-auto nPbatch_montgomery25519 c
scripts/dispatch auto nG merged25519 arm64 lib25519 < selected/nG_merged25519 > dispatch-auto/nG_merged25519.c
scripts/compiledefault dispatch-auto nG_merged25519 c
scripts/dispatch auto nG montgomery25519 arm64 lib25519 < selected/nG_montgomery25519 > dispatch-auto/nG_montgomery25519.c
scripts/compiledefault dispatch-auto nG_montgomery25519 c
scripts/dispatch auto mGnP ed25519 arm64 lib25519 < selected/mGnP_ed25519 > dispatch-auto/mGnP_ed25519.c
scripts/compiledefault dispatch-auto mGnP_ed25519 c
scripts/dispatch auto multiscalar ed25519 arm64 lib25519 < selected/multiscalar_ed25519 > dispatch-auto/multiscalar_ed25519.c
scripts/compiledefault dispatch-auto multiscalar_ed25519 c
scripts/dispatch auto dh x25519 arm64 lib25519 < selected/dh_x25519 > dispatch-auto/dh_x25519.c
scripts/compiledefault dispatch-auto dh_x25519 c
scripts/dispatch auto sign ed25519 arm64 lib25519 < selected/sign_ed25519 > dispatch-auto/sign_ed25519.c
scripts/compiledefault dispatch-auto sign_ed25519 c
touch dispatch-auto-all
scripts/dispatch manual verify 32 arm64 lib25519 < selected/verify_32 > dispatch-manual/verify_32.c
scripts/compiledefault dispatch-manual verify_32 c
scripts/dispatch manual hashblocks sha512 arm64 lib25519 < selected/hashblocks_sha512 > dispatch-manual/hashblocks_sha512.c
scripts/compiledefault dispatch-manual hashblocks_sha512 c
scripts/dispatch manual hash sha512 arm64 lib25519 < selected/hash_sha512 > dispatch-manual/hash_sha512.c
scripts/compiledefault dispatch-manual hash_sha512 c
scripts/dispatch manual pow inv25519 arm64 lib25519 < selected/pow_inv25519 > dispatch-manual/pow_inv25519.c
scripts/compiledefault dispatch-manual pow_inv25519 c
scripts/dispatch manual powbatch inv25519 arm64 lib25519 < selected/powbatch_inv25519 > dispatch-manual/powbatch_inv25519.c
scripts/compiledefault dispatch-manual powbatch_inv25519 c
scripts/dispatch manual nP montgomery25519 arm64 lib25519 < selected/nP_montgomery25519 > dispatch-manual/nP_montgomery25519.c
scripts/compiledefault dispatch-manual nP_montgomery25519 c
scripts/dispatch manual nPbatch montgomery25519 arm64 lib25519 < selected/nPbatch_montgomery25519 > dispatch-manual/nPbatch_montgomery25519.c
scripts/compiledefault dispatch-manual nPbatch_montgomery25519 c
scripts/dispatch manual nG merged25519 arm64 lib25519 < selected/nG_merged25519 > dispatch-manual/nG_merged25519.c
scripts/compiledefault dispatch-manual nG_merged25519 c
scripts/dispatch manual nG montgomery25519 arm64 lib25519 < selected/nG_montgomery25519 > dispatch-manual/nG_montgomery25519.c
scripts/compiledefault dispatch-manual nG_montgomery25519 c
scripts/dispatch manual mGnP ed25519 arm64 lib25519 < selected/mGnP_ed25519 > dispatch-manual/mGnP_ed25519.c
scripts/compiledefault dispatch-manual mGnP_ed25519 c
scripts/dispatch manual multiscalar ed25519 arm64 lib25519 < selected/multiscalar_ed25519 > dispatch-manual/multiscalar_ed25519.c
scripts/compiledefault dispatch-manual multiscalar_ed25519 c
scripts/dispatch manual dh x25519 arm64 lib25519 < selected/dh_x25519 > dispatch-manual/dh_x25519.c
scripts/compiledefault dispatch-manual dh_x25519 c
scripts/dispatch manual sign ed25519 arm64 lib25519 < selected/sign_ed25519 > dispatch-manual/sign_ed25519.c
scripts/compiledefault dispatch-manual sign_ed25519 c
touch dispatch-manual-all
touch compilers-all
scripts/compiledefault cpuid default c
touch cpuid-all
scripts/ofiles < odirs
scripts/staticlib lib25519
scripts/sharedlib lib25519 -lrandombytes
rm -f package/lib/lib25519.so
ln -s lib25519.so.1 package/lib/lib25519.so
scripts/compiledefault command ed25519-keypair c -I include -I include-build
cd command && ./link bin/ed25519-keypair ed25519-keypair.o lib/lib25519.so
scripts/compiledefault command ed25519-open c -I include -I include-build
cd command && ./link bin/ed25519-open ed25519-open.o lib/lib25519.so
scripts/compiledefault command ed25519-sign c -I include -I include-build
cd command && ./link bin/ed25519-sign ed25519-sign.o lib/lib25519.so
scripts/compiledefault command lib25519-speed c -I include -I include-build
cd command && ./link bin/lib25519-speed lib25519-speed.o lib/lib25519.so -lcpucycles -lrandombytes
scripts/compiledefault command lib25519-test c -I include -I include-build
cd command && ./link bin/lib25519-test lib25519-test.o lib/lib25519.so
scripts/compiledefault command x25519-dh c -I include -I include-build
cd command && ./link bin/x25519-dh x25519-dh.o lib/lib25519.so
scripts/compiledefault command x25519-keypair c -I include -I include-build
cd command && ./link bin/x25519-keypair x25519-keypair.o lib/lib25519.so
make[2]: Leaving directory '/build/source/build/arm64'
make[1]: Leaving directory '/build/source/build'
Running phase: installPhase
install flags: SHELL=/nix/store/gwqh47kdw6y1gv7mfwy0y00s692bs90f-bash-5.2p26/bin/bash install
cd build && make install
make[1]: Entering directory '/build/source/build'
cd arm64 && make install
make[2]: Entering directory '/build/source/build/arm64'
scripts/install /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321
make[2]: Leaving directory '/build/source/build/arm64'
make[1]: Leaving directory '/build/source/build'
Running phase: fixupPhase
moving /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/man to /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin/ed25519-keypair
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin/x25519-dh
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin/x25519-keypair
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin/ed25519-open
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin/lib25519-speed
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin/ed25519-sign
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin/lib25519-test
shrinking /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/lib/lib25519.so.1
checking for references to /build/ in /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321...
gzipping man pages under /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/share/man/
patching script interpreter paths in /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321
stripping (with command strip and flags -S -p) in  /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/lib /nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321/bin
Running phase: installCheckPhase
lib25519 version 20240321
lib25519 arch arm64
cpuid 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
verify offset 0
verify selected implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
verify 0 implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
verify offset 1
verify selected implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
verify 0 implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hashblocks_sha512 offset 0
hashblocks_sha512 selected implementation wflip compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hashblocks_sha512 0 implementation wflip compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hashblocks_sha512 offset 1
hashblocks_sha512 selected implementation wflip compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hashblocks_sha512 0 implementation wflip compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hash_sha512 offset 0
hash_sha512 selected implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hash_sha512 0 implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hash_sha512 offset 1
hash_sha512 selected implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
hash_sha512 0 implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
pow_inv25519 offset 0
pow_inv25519 selected implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
pow_inv25519 0 implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
pow_inv25519 offset 1
pow_inv25519 selected implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
pow_inv25519 0 implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
powbatch_inv25519 offset 0
powbatch_inv25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
powbatch_inv25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
powbatch_inv25519 offset 1
powbatch_inv25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
powbatch_inv25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nP_montgomery25519 offset 0
nP_montgomery25519 selected implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nP_montgomery25519 0 implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nP_montgomery25519 offset 1
nP_montgomery25519 selected implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nP_montgomery25519 0 implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nPbatch_montgomery25519 offset 0
nPbatch_montgomery25519 selected implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nPbatch_montgomery25519 0 implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nPbatch_montgomery25519 offset 1
nPbatch_montgomery25519 selected implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nPbatch_montgomery25519 0 implementation ref compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_merged25519 offset 0
nG_merged25519 selected implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_merged25519 0 implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_merged25519 offset 1
nG_merged25519 selected implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_merged25519 0 implementation arm64-maa4-intmul compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_montgomery25519 offset 0
nG_montgomery25519 selected implementation usemerged compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_montgomery25519 0 implementation usemerged compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_montgomery25519 offset 1
nG_montgomery25519 selected implementation usemerged compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
nG_montgomery25519 0 implementation usemerged compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
mGnP_ed25519 offset 0
mGnP_ed25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
mGnP_ed25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
mGnP_ed25519 offset 1
mGnP_ed25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
mGnP_ed25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
multiscalar_ed25519 offset 0
multiscalar_ed25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
multiscalar_ed25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
multiscalar_ed25519 offset 1
multiscalar_ed25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
multiscalar_ed25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
dh_x25519 offset 0
dh_x25519 selected implementation wrapper compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
dh_x25519 0 implementation wrapper compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
dh_x25519 offset 1
dh_x25519 selected implementation wrapper compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
dh_x25519 0 implementation wrapper compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
sign_ed25519 offset 0
sign_ed25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
sign_ed25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
sign_ed25519 offset 1
sign_ed25519 selected implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
sign_ed25519 0 implementation ref10 compiler gcc -Wall -fPIC -fwrapv -O2; gcc (GCC) 13.3.0; Copyright (C) 2023 Free Software Foundation, Inc.; This is free software; see the source for copying conditions.  There is NO; warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
all tests succeeded
installCheckPhase completed in 1 minutes 19 seconds
/nix/store/13zhizk167sba4cc99bjlfycw01agkrd-lib25519-20240321
```
