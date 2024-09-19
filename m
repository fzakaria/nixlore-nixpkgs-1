From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] haskellPackages: update hackage
Date: Thu, 19 Sep 2024 11:31:40 +0000
Message-ID: <339272.c2360733996@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272#issuecomment-2360733996
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.riscv64.haskell.compiler.ghc8107` has apparently regressed… that's what you get for not adding the job right away…

FTR this is the failure:

```
"inplace/bin/hsc2hs" '--cc=gcc' '--ld=gcc'  --cross-safe -I/nix/store/gq9dvrlkhl9j13g68grbx51zfk11ilcy-gmp-with-cxx-riscv64-unknown-linux-gnu-6.3.0-dev/include --cflag=-Wall   --cflag=-Dx86_64_HOST_ARCH --cflag=-Dlinux_HOST_OS --cflag=-D__GLASGOW_HASKELL__=810 '--cflag=-Wall' '--cflag=-Ilibraries/ghci/dist-boot/build/./autogen' '--cflag=-I/nix/store/zaj9airx5rb5sg2kpcv9gdf7j7libiml-libffi-riscv64-unknown-linux-gnu-3.3-dev/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/unix-2.7.2.2/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/unix-2.7.2.2/dist-install/build/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/time-1.9.3/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/time-1.9.3/dist-install/build/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/bytestring-0.10.12.0/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/bytestring-0.10.12.0/dist-install/build/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/base-4.14.3.0/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/base-4.14.3.0/dist-install/build/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/integer-gmp-1.0.3.0/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/integer-gmp-1.0.3.0/dist-install/build/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/include' '--cflag=-I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/dist-install/build/include' '--cflag=-Werror=unused-but-set-variable' '--cflag=-Wno-error=inline'  --cflag=-Ilibraries/ghci/dist-boot/build/./autogen --cflag=-include --cflag=libraries/ghci/dist-boot/build/./autogen/cabal_macros.h   libraries/ghci/./GHCi/InfoTable.hsc -o libraries/ghci/dist-boot/build/GHCi/InfoTable.hs
compiling libraries/ghci/dist-boot/build/GHCi/FFI_hsc_make.c failed (exit code 1)
rsp file was: "libraries/ghci/dist-boot/build/GHCi/hsc2hscall9864-0.rsp"
command was: gcc -c libraries/ghci/dist-boot/build/GHCi/FFI_hsc_make.c -o libraries/ghci/dist-boot/build/GHCi/FFI_hsc_make.o -I/nix/store/gq9dvrlkhl9j13g68grbx51zfk11ilcy-gmp-with-cxx-riscv64-unknown-linux-gnu-6.3.0-dev/include -Wall -Dx86_64_HOST_ARCH -Dlinux_HOST_OS -D__GLASGOW_HASKELL__=810 -Wall -Ilibraries/ghci/dist-boot/build/./autogen -I/nix/store/zaj9airx5rb5sg2kpcv9gdf7j7libiml-libffi-riscv64-unknown-linux-gnu-3.3-dev/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/unix-2.7.2.2/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/unix-2.7.2.2/dist-install/build/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/time-1.9.3/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/time-1.9.3/dist-install/build/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/bytestring-0.10.12.0/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/bytestring-0.10.12.0/dist-install/build/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/base-4.14.3.0/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/base-4.14.3.0/dist-install/build/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/integer-gmp-1.0.3.0/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/integer-gmp-1.0.3.0/dist-install/build/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/include -I/nix/store/rlad69w7gmlprvj8i4bbhmrn25jd67qs-ghc-binary-8.10.7/lib/ghc-8.10.7/dist-install/build/include -Werror=unused-but-set-variable -Wno-error=inline -Ilibraries/ghci/dist-boot/build/./autogen -include libraries/ghci/dist-boot/build/./autogen/cabal_macros.h -I/build/ghc-8.10.7/inplace/lib/include/
error: In file included from /nix/store/zaj9airx5rb5sg2kpcv9gdf7j7libiml-libffi-riscv64-unknown-linux-gnu-3.3-dev/include/ffi.h:58,
                 from FFI.hsc:9:
/nix/store/zaj9airx5rb5sg2kpcv9gdf7j7libiml-libffi-riscv64-unknown-linux-gnu-3.3-dev/include/ffitarget.h:36:2: error: #error "libffi was configured for a RISC-V target but this does not appear to be a RISC-V compiler."
   36 | #error "libffi was configured for a RISC-V target but this does not appear to be a RISC-V compiler."
      |  ^~~~~

compiler/ghc.mk:307: compiler/stage1/build/.depend-v.haskell: No such file or directory
make[1]: *** [libraries/ghci/ghc.mk:3: libraries/ghci/dist-boot/build/GHCi/FFI.hs] Error 1
```

This doesn't seem to have worked in the last weeks at all which makes me think this could be related to the downgrade of libffi from 3.4 -> 3.3 for GHC 8.10.7. Will need to try and confirm that.
