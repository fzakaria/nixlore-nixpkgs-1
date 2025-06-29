From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: texliveFull
Date: Sun, 29 Jun 2025 14:49:43 +0000
Message-ID: <421014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421014
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

trying to install texliveFull from master (I chose unstable above, since master isn’t listed), results in the build failure, e.g. 

`nix-shell -I nixpkgs=. -p texliveFull`

but the failure seems to be caused by `python313Packages.xgboost`. However, it’s cross is also grey, but there is no link to see where the error is being propagated from.



### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301326651

### Relevant log output

```console
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_parse.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_parse.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_prng.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_prng.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_profile.lo ../../../libs/luajit/LuaJIT-src/src/lj_profile.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_profile.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_profile.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_record.lo ../../../libs/luajit/LuaJIT-src/src/lj_record.c
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_serialize.lo ../../../libs/luajit/LuaJIT-src/src/lj_serialize.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_record.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_record.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_serialize.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_serialize.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_snap.lo ../../../libs/luajit/LuaJIT-src/src/lj_snap.c
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_state.lo ../../../libs/luajit/LuaJIT-src/src/lj_state.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_snap.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_snap.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_state.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_state.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_str.lo ../../../libs/luajit/LuaJIT-src/src/lj_str.c
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_strfmt.lo ../../../libs/luajit/LuaJIT-src/src/lj_strfmt.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_str.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_str.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_strfmt.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_strfmt.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_strfmt_num.lo ../../../libs/luajit/LuaJIT-src/src/lj_strfmt_num.c
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_strscan.lo ../../../libs/luajit/LuaJIT-src/src/lj_strscan.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_strfmt_num.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_strfmt_num.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_strscan.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_strscan.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_tab.lo ../../../libs/luajit/LuaJIT-src/src/lj_tab.c
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_trace.lo ../../../libs/luajit/LuaJIT-src/src/lj_trace.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_tab.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_tab.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_trace.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_trace.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_udata.lo ../../../libs/luajit/LuaJIT-src/src/lj_udata.c
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_vmevent.lo ../../../libs/luajit/LuaJIT-src/src/lj_vmevent.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_udata.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_udata.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_vmevent.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_vmevent.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/lj_vmmath.lo ../../../libs/luajit/LuaJIT-src/src/lj_vmmath.c
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -c -o LuaJIT-src/src/luajit.lo ../../../libs/luajit/LuaJIT-src/src/luajit.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/luajit.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/luajit.o
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -Wall -g -O2 -c ../../../libs/luajit/LuaJIT-src/src/lj_vmmath.c  -fno-common -DPIC -o LuaJIT-src/src/.libs/lj_vmmath.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit  -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE  -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -g -O2 -c -o lj_vm_asm.lo lj_vm_asm.S
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../../../libs/luajit -I../../../libs/luajit/LuaJIT-src/src -DLUAJIT_ENABLE_LUA52COMPAT -DLUAI_HASHLIMIT=6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -U_FORTIFY_SOURCE -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector -g -O2 -c lj_vm_asm.S  -fno-common -DPIC -o .libs/lj_vm_asm.o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=link clang -fomit-frame-pointer -DLUAJIT_UNWIND_EXTERNAL -fno-stack-protector  -Wall -g -O2 -bindir /nix/store/0nyimg8hvnq5c3q8vnpx03b4isxlysxb-texlive-bin-big-2025/bin -no-undefined -version-info 3:81742:1 -image_base 7fff04c4a000  -o libtexluajit.la -rpath /nix/store/0nyimg8hvnq5c3q8vnpx03b4isxlysxb-texlive-bin-big-2025/lib lbitlib.lo lib_base.lo lib_buffer.lo lib_bit.lo lib_debug.lo lib_ffi.lo lib_io.lo lib_jit.lo lib_math.lo lib_os.lo lib_package.lo lib_string.lo lib_table.lo LuaJIT-src/src/lib_aux.lo LuaJIT-src/src/lib_init.lo LuaJIT-src/src/lj_alloc.lo LuaJIT-src/src/lj_api.lo LuaJIT-src/src/lj_asm.lo LuaJIT-src/src/lj_assert.lo LuaJIT-src/src/lj_bc.lo LuaJIT-src/src/lj_bcread.lo LuaJIT-src/src/lj_bcwrite.lo LuaJIT-src/src/lj_buf.lo LuaJIT-src/src/lj_carith.lo LuaJIT-src/src/lj_ccallback.lo LuaJIT-src/src/lj_ccall.lo LuaJIT-src/src/lj_cconv.lo LuaJIT-src/src/lj_cdata.lo LuaJIT-src/src/lj_char.lo LuaJIT-src/src/lj_clib.lo LuaJIT-src/src/lj_cparse.lo LuaJIT-src/src/lj_crecord.lo LuaJIT-src/src/lj_ctype.lo LuaJIT-src/src/lj_debug.lo LuaJIT-src/src/lj_dispatch.lo LuaJIT-src/src/lj_err.lo LuaJIT-src/src/lj_ffrecord.lo LuaJIT-src/src/lj_func.lo LuaJIT-src/src/lj_gc.lo LuaJIT-src/src/lj_gdbjit.lo LuaJIT-src/src/lj_ir.lo LuaJIT-src/src/lj_lex.lo LuaJIT-src/src/lj_lib.lo LuaJIT-src/src/lj_load.lo LuaJIT-src/src/lj_mcode.lo LuaJIT-src/src/lj_meta.lo LuaJIT-src/src/lj_obj.lo LuaJIT-src/src/lj_opt_dce.lo LuaJIT-src/src/lj_opt_fold.lo LuaJIT-src/src/lj_opt_loop.lo LuaJIT-src/src/lj_opt_mem.lo LuaJIT-src/src/lj_opt_narrow.lo LuaJIT-src/src/lj_opt_sink.lo LuaJIT-src/src/lj_opt_split.lo LuaJIT-src/src/lj_parse.lo LuaJIT-src/src/lj_prng.lo LuaJIT-src/src/lj_profile.lo LuaJIT-src/src/lj_record.lo LuaJIT-src/src/lj_serialize.lo LuaJIT-src/src/lj_snap.lo LuaJIT-src/src/lj_state.lo LuaJIT-src/src/lj_str.lo LuaJIT-src/src/lj_strfmt.lo LuaJIT-src/src/lj_strfmt_num.lo LuaJIT-src/src/lj_strscan.lo LuaJIT-src/src/lj_tab.lo LuaJIT-src/src/lj_trace.lo LuaJIT-src/src/lj_udata.lo LuaJIT-src/src/lj_vmevent.lo LuaJIT-src/src/lj_vmmath.lo LuaJIT-src/src/luajit.lo lj_vm_asm.lo  
libtool: link: clang -dynamiclib  -o .libs/libtexluajit.2.dylib  .libs/lbitlib.o .libs/lib_base.o .libs/lib_buffer.o .libs/lib_bit.o .libs/lib_debug.o .libs/lib_ffi.o .libs/lib_io.o .libs/lib_jit.o .libs/lib_math.o .libs/lib_os.o .libs/lib_package.o .libs/lib_string.o .libs/lib_table.o LuaJIT-src/src/.libs/lib_aux.o LuaJIT-src/src/.libs/lib_init.o LuaJIT-src/src/.libs/lj_alloc.o LuaJIT-src/src/.libs/lj_api.o LuaJIT-src/src/.libs/lj_asm.o LuaJIT-src/src/.libs/lj_assert.o LuaJIT-src/src/.libs/lj_bc.o LuaJIT-src/src/.libs/lj_bcread.o LuaJIT-src/src/.libs/lj_bcwrite.o LuaJIT-src/src/.libs/lj_buf.o LuaJIT-src/src/.libs/lj_carith.o LuaJIT-src/src/.libs/lj_ccallback.o LuaJIT-src/src/.libs/lj_ccall.o LuaJIT-src/src/.libs/lj_cconv.o LuaJIT-src/src/.libs/lj_cdata.o LuaJIT-src/src/.libs/lj_char.o LuaJIT-src/src/.libs/lj_clib.o LuaJIT-src/src/.libs/lj_cparse.o LuaJIT-src/src/.libs/lj_crecord.o LuaJIT-src/src/.libs/lj_ctype.o LuaJIT-src/src/.libs/lj_debug.o LuaJIT-src/src/.libs/lj_dispatch.o LuaJIT-src/src/.libs/lj_err.o LuaJIT-src/src/.libs/lj_ffrecord.o LuaJIT-src/src/.libs/lj_func.o LuaJIT-src/src/.libs/lj_gc.o LuaJIT-src/src/.libs/lj_gdbjit.o LuaJIT-src/src/.libs/lj_ir.o LuaJIT-src/src/.libs/lj_lex.o LuaJIT-src/src/.libs/lj_lib.o LuaJIT-src/src/.libs/lj_load.o LuaJIT-src/src/.libs/lj_mcode.o LuaJIT-src/src/.libs/lj_meta.o LuaJIT-src/src/.libs/lj_obj.o LuaJIT-src/src/.libs/lj_opt_dce.o LuaJIT-src/src/.libs/lj_opt_fold.o LuaJIT-src/src/.libs/lj_opt_loop.o LuaJIT-src/src/.libs/lj_opt_mem.o LuaJIT-src/src/.libs/lj_opt_narrow.o LuaJIT-src/src/.libs/lj_opt_sink.o LuaJIT-src/src/.libs/lj_opt_split.o LuaJIT-src/src/.libs/lj_parse.o LuaJIT-src/src/.libs/lj_prng.o LuaJIT-src/src/.libs/lj_profile.o LuaJIT-src/src/.libs/lj_record.o LuaJIT-src/src/.libs/lj_serialize.o LuaJIT-src/src/.libs/lj_snap.o LuaJIT-src/src/.libs/lj_state.o LuaJIT-src/src/.libs/lj_str.o LuaJIT-src/src/.libs/lj_strfmt.o LuaJIT-src/src/.libs/lj_strfmt_num.o LuaJIT-src/src/.libs/lj_strscan.o LuaJIT-src/src/.libs/lj_tab.o LuaJIT-src/src/.libs/lj_trace.o LuaJIT-src/src/.libs/lj_udata.o LuaJIT-src/src/.libs/lj_vmevent.o LuaJIT-src/src/.libs/lj_vmmath.o LuaJIT-src/src/.libs/luajit.o .libs/lj_vm_asm.o    -g -O2   -install_name  /nix/store/0nyimg8hvnq5c3q8vnpx03b4isxlysxb-texlive-bin-big-2025/lib/libtexluajit.2.dylib -compatibility_version 4 -current_version 4.81742 -Wl,-single_module
ld: malformed 64-bit a.b.c.d.e version number: 4.81742
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[5]: *** [Makefile:1075: libtexluajit.la] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-texlive-bin-big-2025.drv-1/texlive-20250308-source/WorkDir/libs/luajit'
make[4]: *** [Makefile:1312: all-recursive] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-texlive-bin-big-2025.drv-1/texlive-20250308-source/WorkDir/libs/luajit'
make[3]: *** [Makefile:859: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-texlive-bin-big-2025.drv-1/texlive-20250308-source/WorkDir/libs/luajit'
make[2]: *** [Makefile:913: recurse] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-texlive-bin-big-2025.drv-1/texlive-20250308-source/WorkDir/libs'
make[1]: *** [Makefile:484: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-texlive-bin-big-2025.drv-1/texlive-20250308-source/WorkDir/libs'
make: *** [Makefile:580: all-recursive] Error 1
```

### Additional context

I found this while reviewing https://github.com/NixOS/nixpkgs/pull/419913 for aarch64-darwin. Also, as explained above, the error is propagated from python313Packages.xgboost, which you can find here: https://hydra.nixos.org/build/301326287 but its cross is grey, indicating that it’s caused by something else?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.0.0) 2.26.3`
 - nixpkgs: `/nix/store/k6987jxyszl0ii13inj67pim1j4rbcaz-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421014
