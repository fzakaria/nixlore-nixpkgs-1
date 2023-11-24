From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 120 crashing on WebGL on NixOS 23.05
Date: Fri, 24 Nov 2023 15:24:55 +0000
Message-ID: <269571.c1825819293@nixpkgs.nixlore.dev>
In-Reply-To: <269571@nixpkgs.nixlore.dev>
References: <269571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269571#issuecomment-1825819293
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing the “good” build log (https://hydra.nixos.org/build/241859143) with the “bad” one (https://hydra.nixos.org/build/242110774) shows the difference in clang versions (and the extra `-std=gnu++17` option for the `nixos-23.05` build, which uses clang-15):
```diff
-/nix/store/0szfvpknzs1ykh5s3zaavskq42kp7qvv-clang-wrapper-15.0.7/bin/clang++ -std=gnu++17
+/nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/bin/clang++
```
And the difference is indeed in the compiler behavior.  Using the `pain.cc` test file from the Mozilla bug report:
```c++
#include <iostream>
void pain() {
  std::cout << "[pain] " << std::locale::classic().name() <<"\n";
}
```
With the new compiler from `nixos-unstable`:
```
❯ /nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/bin/clang++ -v -fPIC -shared -o libpain.so pain.cc
clang version 16.0.6
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/5ql31bfsgynanf794wnl2wlbs23q7b8h-clang-16.0.6/bin
Found candidate GCC installation: /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0
Found candidate GCC installation: /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0
Selected GCC installation: /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/5ql31bfsgynanf794wnl2wlbs23q7b8h-clang-16.0.6/bin/clang-16" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name pain.cc -mrelocation-model pic -pic-level 2 -fhalf-no-semantic-interposition -mframe-pointer=all -fmath-errno -ffp-contract=on -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu x86-64 -tune-cpu generic -mllvm -treat-scalable-fixed-error-as-warning -debugger-tuning=gdb -v -fcoverage-compilation-dir=/home/vsu/Projects/Junk/libstdcxx-test -nostdsysteminc -resource-dir /nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/resource-root -idirafter /nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include -isystem /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/include/c++/12.3.0 -isystem /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/include/c++/12.3.0/x86_64-unknown-linux-gnu -internal-isystem /nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/resource-root/include -fdeprecated-macro -fdebug-compilation-dir=/home/vsu/Projects/Junk/libstdcxx-test -ferror-limit 19 -fgnuc-version=4.2.1 -fcxx-exceptions -fexceptions -fcolor-diagnostics -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o /tmp/pain-3ea9df.o -x c++ pain.cc
clang -cc1 version 16.0.6 based upon LLVM 16.0.6 default target x86_64-unknown-linux-gnu
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/include/c++/12.3.0
 /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/include/c++/12.3.0/x86_64-unknown-linux-gnu
 /nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/resource-root/include
 /nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include
End of search list.
 "/nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/bin/ld" --hash-style=gnu --eh-frame-hdr -m elf_x86_64 -shared -o libpain.so /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/crti.o /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/crtbeginS.o -L/nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib -L/nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0 -L/nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib -L/nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0//lib -L/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib -L/nix/store/d853i1aciijvq2bp75nb22vr04qp3v24-clang-16.0.6-lib/lib -L/nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0 -L/nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0/../../../../lib64 -dynamic-linker=/nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/ld-linux-x86-64.so.2 /tmp/pain-3ea9df.o -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc /nix/store/hf2gy3km07d5m0p1lwmja0rg9wlnmyr7-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/crtendS.o /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/crtn.o

❯ /nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/bin/nm -D libpain.so | grep ' T '
0000000000001b20 T _Z4painv
```
With the old compiler from `nixos-23.05`:
```
❯ /nix/store/0szfvpknzs1ykh5s3zaavskq42kp7qvv-clang-wrapper-15.0.7/bin/clang++ -v -fPIC -shared -o libpain.so pain.cc
clang version 15.0.7
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/c0mn6zjclhqx9l2y1ny088kphcgkk84i-clang-15.0.7/bin
Found candidate GCC installation: /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0
Found candidate GCC installation: /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0
Selected GCC installation: /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/c0mn6zjclhqx9l2y1ny088kphcgkk84i-clang-15.0.7/bin/clang-15" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all --mrelax-relocations -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name pain.cc -mrelocation-model pic -pic-level 2 -fhalf-no-semantic-interposition -mframe-pointer=all -fmath-errno -ffp-contract=on -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu x86-64 -tune-cpu generic -mllvm -treat-scalable-fixed-error-as-warning -debugger-tuning=gdb -v -fcoverage-compilation-dir=/home/vsu/Projects/Junk/libstdcxx-test -nostdsysteminc -resource-dir /nix/store/0szfvpknzs1ykh5s3zaavskq42kp7qvv-clang-wrapper-15.0.7/resource-root -idirafter /nix/store/linb70pgp53f0kygxm5wk163dx22d681-glibc-2.37-45-dev/include -isystem /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/include/c++/12.2.0 -isystem /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/include/c++/12.2.0/x86_64-unknown-linux-gnu -internal-isystem /nix/store/0szfvpknzs1ykh5s3zaavskq42kp7qvv-clang-wrapper-15.0.7/resource-root/include -fdeprecated-macro -fdebug-compilation-dir=/home/vsu/Projects/Junk/libstdcxx-test -ferror-limit 19 -fgnuc-version=4.2.1 -fcxx-exceptions -fexceptions -fcolor-diagnostics -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o /tmp/pain-d328d9.o -x c++ pain.cc
clang -cc1 version 15.0.7 based upon LLVM 15.0.7 default target x86_64-unknown-linux-gnu
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/include/c++/12.2.0
 /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/include/c++/12.2.0/x86_64-unknown-linux-gnu
 /nix/store/0szfvpknzs1ykh5s3zaavskq42kp7qvv-clang-wrapper-15.0.7/resource-root/include
 /nix/store/linb70pgp53f0kygxm5wk163dx22d681-glibc-2.37-45-dev/include
End of search list.
 "/nix/store/0szfvpknzs1ykh5s3zaavskq42kp7qvv-clang-wrapper-15.0.7/bin/ld" --eh-frame-hdr -m elf_x86_64 -shared -o libpain.so /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib/crti.o /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtbeginS.o -L/nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib -L/nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0 -L/nix/store/bmfc7mrr7kilf45wpfd60davjaqfmagv-gcc-12.2.0-lib/x86_64-unknown-linux-gnu/lib -L/nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0//lib -L/nix/store/8vfh3zzdrsrg8v2763n4acy622ai2h2c-gcc-12.2.0-libgcc/lib -L/nix/store/irg3aj4ikr12kszdvk83m5q544wjs3sh-clang-15.0.7-lib/lib -L/nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0 -L/nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../lib64 -dynamic-linker=/nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib/ld-linux-x86-64.so.2 /tmp/pain-d328d9.o -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc /nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtendS.o /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib/crtn.o

❯ /nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/bin/nm -D libpain.so | grep ' T ' | grep _S_initialize
00000000000bbc80 T _ZNSt6locale13_S_initializeEv
00000000000bbc20 T _ZNSt6locale18_S_initialize_onceEv
00000000000b8c50 T _ZNSt6locale5facet18_S_initialize_onceEv

❯ /nix/store/cpaw2fx5vdf7f2m552klp8ldasfn5mga-clang-wrapper-16.0.6/bin/nm -D libpain.so | grep ' T ' | wc -l
768
```
Apparently the important difference here is that the compiler from `nixos-unstable` passes the `-L/nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib` option to `ld`, and the `/nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib` directory contains `libstdc++.so`, therefore the linker uses the definitions from the `libstdc++.so` shared library as intended.  However, the compiler from `nixos-23.05` passes the `-L/nix/store/bmfc7mrr7kilf45wpfd60davjaqfmagv-gcc-12.2.0-lib/x86_64-unknown-linux-gnu/lib` option, which refers to a nonexistent directory (`/nix/store/bmfc7mrr7kilf45wpfd60davjaqfmagv-gcc-12.2.0-lib/lib` actually exists, and there is the `/nix/store/bmfc7mrr7kilf45wpfd60davjaqfmagv-gcc-12.2.0-lib/lib64` symlink, but these directories are not mentioned in the `ld` parameters), therefore the linker does not see `libstdc++.so` and uses only `libstdc++.a` from ` -L/nix/store/jgdz5wfqc6q6qhy17lsqnfpbkfi1fcar-gcc-12.2.0//lib`, so the resulting shared library contains copies of all libstdc++ functions, which breaks things when `-Wl,-Bsymbolic-functions` is also specified.

So apparently the real problem is that `clang` in the `nixos-22.05` branch uses wrong library paths for the GCC libraries.
