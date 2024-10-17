From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.Perennial: init at unstable-2024-10-17
Date: Thu, 17 Oct 2024 19:05:02 +0000
Message-ID: <349328.c2420323888@nixpkgs.nixlore.dev>
In-Reply-To: <349328@nixpkgs.nixlore.dev>
References: <349328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349328#issuecomment-2420323888
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing locally, I have this weird permission error:
```console
> nix build .#coqPackages_8_19.Perennial
note: keeping build directory '/private/tmp/nix-build-coq8.19-Perennial-unstable-2024-10-17.drv-5'
error: builder for '/nix/store/mmj0bsqgnw10lcs37zwa1p89x5j9g1q8-coq8.19-Perennial-unstable-2024-10-17.drv' failed with exit code 2;
       last 10 log lines:
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/frac.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/gmap.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/view.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/proofmode/proofmode.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/dfrac.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/bi/lib/fractional.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/big_op.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/local_updates.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/proofmode_classes.vo] Error 1
       > make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/prelude/options.vo] Error 1
       For full logs, run 'nix log /nix/store/mmj0bsqgnw10lcs37zwa1p89x5j9g1q8-coq8.19-Perennial-unstable-2024-10-17.drv'.
> nix log /nix/store/mmj0bsqgnw10lcs37zwa1p89x5j9g1q8-coq8.19-Perennial-unstable-2024-10-17.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/awkvvhmad5jkagaqqa6wc0cnv2ynifmp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/0w0hhy7rmn5xisasdr4v4p958x114sj1-bash-5.2p32/bin/bash TIMED=false
COQDEP .coqdeps.d
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/bi/lib/fractional.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/proofmode/proofmode.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/view.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/frac.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/dfrac.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/proofmode_classes.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/gmap.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/big_op.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/local_updates.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/prelude/options.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/auth.v
COQC /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/gset.v
Warning:
/nix/store/spwagiy76kjhnkiapl96vi9v7azkdmyq-coq8.19-stdpp-1.10.0/lib/coq/8.19/user-contrib/stdpp/unstable
was previously bound to stdpp.unstable; it is remapped to
stdpp.unstable.unstable [overriding-logical-loadpath,filesystem,default]
Warning:
/nix/store/spwagiy76kjhnkiapl96vi9v7azkdmyq-coq8.19-stdpp-1.10.0/lib/coq/8.19/user-contrib/stdpp/bitvector
was previously bound to stdpp.bitvector; it is remapped to
stdpp.unstable.bitvector [overriding-logical-loadpath,filesystem,default]
Warning:
/nix/store/spwagiy76kjhnkiapl96vi9v7azkdmyq-coq8.19-stdpp-1.10.0/lib/coq/8.19/user-contrib/stdpp
was previously bound to stdpp; it is remapped to stdpp.unstable
[overriding-logical-loadpath,filesystem,default]
...
Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/auth.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/frac.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/proofmode_classes.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/gset.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/view.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/prelude/options.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/gmap.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/proofmode/proofmode.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/big_op.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/local_updates.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/bi/lib/fractional.glob: Permission denied"

Error:
System error: "/nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/dfrac.glob: Permission denied"

make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/auth.vo] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/gset.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/frac.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/gmap.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/view.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/proofmode/proofmode.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/dfrac.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/bi/lib/fractional.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/big_op.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/local_updates.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/algebra/proofmode_classes.vo] Error 1
make: *** [Makefile:59: /nix/store/ikdynh6bd1k173azslxhdifw6g1l41cg-coq8.19-iris-4.2.0/lib/coq/8.19/user-contrib/iris/prelude/options.vo] Error 1
```
