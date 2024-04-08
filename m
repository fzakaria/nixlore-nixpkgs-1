From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Mon, 08 Apr 2024 17:30:23 +0000
Message-ID: <302611.c2043294837@nixpkgs.nixlore.dev>
In-Reply-To: <302611@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#issuecomment-2043294837
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the result not start properly

log
```
=> ./bin/srs -c ./conf/srs.conf 
[2024-04-08 17:29:39.731][INFO][358678][6j151933] XCORE-SRS/5.0.210(Bee)
[2024-04-08 17:29:39.731][INFO][358678][6j151933] config parse complete
[2024-04-08 17:29:39.731][INFO][358678][6j151933] you can check log by: tail -n 30 -f ./objs/srs.log
[2024-04-08 17:29:39.731][INFO][358678][6j151933] please check SRS by: ./etc/init.d/srs status
==358679==LeakSanitizer has encountered a fatal error.
==358679==HINT: For debugging, try setting environment variable LSAN_OPTIONS=verbosity=1:log_threads=1
==358679==HINT: LeakSanitizer does not work under ptrace (strace, gdb, etc)
==358678==LeakSanitizer has encountered a fatal error.
==358678==HINT: For debugging, try setting environment variable LSAN_OPTIONS=verbosity=1:log_threads=1
==358678==HINT: LeakSanitizer does not work under ptrace (strace, gdb, etc)
==358680==LeakSanitizer has encountered a fatal error.
==358680==HINT: For debugging, try setting environment variable LSAN_OPTIONS=verbosity=1:log_threads=1
==358680==HINT: LeakSanitizer does not work under ptrace (strace, gdb, etc)
```
```
=> export  LSAN_OPTIONS=verbosity=1:log_threads=1

=> ./bin/srs -v
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_printf'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_sprintf'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_snprintf'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_fprintf'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_vprintf'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_vsprintf'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_vsnprintf'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__isoc99_vfprintf'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__b64_ntop'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__b64_pton'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__pthread_mutex_lock'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept '__pthread_mutex_unlock'
==357245==Registered root region at 0x70ef0d601e80 of size 128
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d601e80 of size 128
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'pthread_mutexattr_getrobust_np'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdrmem_create'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdrstdio_create'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_short'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_u_short'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_int'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_u_int'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_long'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_u_long'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_hyper'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_u_hyper'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_longlong_t'
==357245==Registered root region at 0x70ef0de01ab0 of size 112
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0de01ab0 of size 112
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_u_longlong_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_int8_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_uint8_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_int16_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_uint16_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_int32_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_uint32_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_int64_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_uint64_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_quad_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_u_quad_t'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_bool'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_enum'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_char'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_u_char'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_float'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_double'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_bytes'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_string'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdrrec_create'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'xdr_destroy'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'crypt'
==357245==Registered root region at 0x70ef0d8016e0 of size 96
==357245==Registered root region at 0x70ef0da007a0 of size 32
==357245==Unregistered root region at 0x70ef0d8016e0 of size 96
==357245==Unregistered root region at 0x70ef0da007a0 of size 32
==357245==AddressSanitizer: failed to intercept 'crypt_r'
==357245==AddressSanitizer: libc interceptors initialized
|| `[0x02008fff7000, 0x10007fff7fff]` || HighShadow ||
|| `[0x00008fff7000, 0x02008fff6fff]` || ShadowGap  ||
|| `[0x00007fff8000, 0x00008fff6fff]` || LowShadow  ||
|| `[0x000000000000, 0x00007fff7fff]` || LowMem     ||
MemToShadow(shadow): 0x00008fff7000 0x000091ff6dff 0x004091ff6e00 0x02008fff6fff
redzone=16
max_redzone=2048
quarantine_size_mb=256M
thread_local_quarantine_size_kb=1024K
malloc_context_size=30
SHADOW_SCALE: 3
SHADOW_GRANULARITY: 8
SHADOW_OFFSET: 0x7fff8000
==357245==Installed the sigaction for signal 11
==357245==Installed the sigaction for signal 7
==357245==Installed the sigaction for signal 8
==357245==T0: FakeStack created: 0x70ef0c200000 -- 0x70ef0cd09000 stack_size_log: 20; mmapped 11300K, noreserve=0 
==357245==T0: stack [0x7fff746eb000,0x7fff74eeb000) size 0x800000; local=0x7fff74ee677c
==357245==AddressSanitizer Init done
5.0.210
==357246==Could not attach to thread 357245 (errno 1).
==357246==Failed suspending threads.
==357245==LeakSanitizer has encountered a fatal error.
==357245==HINT: For debugging, try setting environment variable LSAN_OPTIONS=verbosity=1:log_threads=1
==357245==HINT: LeakSanitizer does not work under ptrace (strace, gdb, etc)
```
