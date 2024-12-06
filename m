From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 06 Dec 2024 17:44:49 +0000
Message-ID: <351010.c2523836318@nixpkgs.nixlore.dev>
In-Reply-To: <351010@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#issuecomment-2523836318
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That one fails due to pthreads not compiling:
> 
> ```
> x86_64-w64-mingw32-ar: `u' modifier ignored since `D' is the default (see `U')
> x86_64-w64-mingw32-ranlib fakelib/libgcc.a
> rm -f fakelib/libgcc_eh.a
> x86_64-w64-mingw32-ar cru fakelib/libgcc_eh.a  
> x86_64-w64-mingw32-ar: `u' modifier ignored since `D' is the default (see `U')
> x86_64-w64-mingw32-ranlib fakelib/libgcc_eh.a
> rm -f fakelib/libgcc_s.a
> x86_64-w64-mingw32-ar cru fakelib/libgcc_s.a  
> x86_64-w64-mingw32-ar: `u' modifier ignored since `D' is the default (see `U')
> x86_64-w64-mingw32-ranlib fakelib/libgcc_s.a
> /nix/store/2l2galvq6zxjafp43ar4z87znk3xwccn-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=link x86_64-w64-mingw32-gcc -Wall -DWIN32_LEAN_AND_MEAN  -g -O2 -no-undefined -version-info 1:0:0 -L./fakelib -Wc,-no-pthread  -o libwinpthread.la -rpath /nix/store/d4gbq2xccvr2z7d4kdx09hf42sy5ijv5-mingw_w64-pthreads-x86_64-w64-mingw32-12.0.0/lib src/libwinpthread_la-barrier.lo src/libwinpthread_la-cond.lo src/libwinpthread_la-misc.lo src/libwinpthread_la-mutex.lo src/libwinpthread_la-rwlock.lo src/libwinpthread_la-spinlock.lo src/libwinpthread_la-thread.lo src/libwinpthread_la-ref.lo src/libwinpthread_la-sem.lo src/libwinpthread_la-sched.lo src/libwinpthread_la-clock.lo src/libwinpthread_la-nanosleep.lo src/version.lo  
> libtool: link: x86_64-w64-mingw32-gcc -shared  src/.libs/libwinpthread_la-barrier.o src/.libs/libwinpthread_la-cond.o src/.libs/libwinpthread_la-misc.o src/.libs/libwinpthread_la-mutex.o src/.libs/libwinpthread_la-rwlock.o src/.libs/libwinpthread_la-spinlock.o src/.libs/libwinpthread_la-thread.o src/.libs/libwinpthread_la-ref.o src/.libs/libwinpthread_la-sem.o src/.libs/libwinpthread_la-sched.o src/.libs/libwinpthread_la-clock.o src/.libs/libwinpthread_la-nanosleep.o src/.libs/version.o   -L./fakelib  -g -O2 -no-pthread   -o .libs/libwinpthread-1.dll -Wl,--enable-auto-image-base -Xlinker --out-implib -Xlinker .libs/libwinpthread.dll.a
> /nix/store/rcxfzrx1vk7kcv81x3r7gy01dlzy4ddv-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: src/.libs/libwinpthread_la-thread.o: in function `pthread_create_wrapper':
> /build/mingw-w64-v12.0.0/mingw-w64-libraries/winpthreads/src/thread.c:1544:(.text+0xb38): undefined reference to `__intrinsic_setjmpex'
> collect2: error: ld returned 1 exit status
> make[2]: *** [Makefile:706: libwinpthread.la] Error 1
> make[2]: Leaving directory '/build/mingw-w64-v12.0.0/mingw-w64-libraries/winpthreads'
> make[1]: *** [Makefile:908: all-recursive] Error 1
> make[1]: Leaving directory '/build/mingw-w64-v12.0.0/mingw-w64-libraries/winpthreads'
> make: *** [Makefile:514: all] Error 2
> ```

Hmm, then that's a change since I made this branch and needs to be addressed in a different PR. I can look into that later. But I've just rebuilt it again here, locally, directly out of my branch. Are you testing a merge of this PR into master?
