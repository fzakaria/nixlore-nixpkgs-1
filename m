From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gotenberg fails because LibreOffice tries to write temp file to /
Date: Wed, 16 Oct 2024 19:48:30 +0000
Message-ID: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `paperless-ngx`, I'm trying to integrate it with the newly added `tika` and `gotenberg` services to index office documents (Word, Excel, etc).

However, upon my `.xls` `gotenborg` invokes `soffice` which crashes with SIGABRT (C++ exception, likely).

Some logs:
```
Oct 16 16:57:04 hp2 systemd-coredump[3478697]: [🡕] Process 3478691 (soffice.bin) of user 61254 dumped core.
...
                                               #0  0x00007fb6f4f6fefc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                                               #1  0x00007fb6f4f1fe86 raise (libc.so.6 + 0x3fe86)
                                               #2  0x00007fb6f4f08935 abort (libc.so.6 + 0x28935)
                                               #3  0x00007fb6f520f44f _ZN12_GLOBAL__N_121signalHandlerFunctionEiP9siginfo_tPv (libuno_sal.so.3 + 0x4044f)
                                               #4  0x00007fb6f4f1ff30 __restore_rt (libc.so.6 + 0x3ff30)
                                               #5  0x00007fb6f4f6fefc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                                               #6  0x00007fb6f4f1fe86 raise (libc.so.6 + 0x3fe86)
                                               #7  0x00007fb6f4f08935 abort (libc.so.6 + 0x28935)
                                               #8  0x00007fb6f0e7a512 _Z8SalAbortRKN3rtl8OUStringEb.cold (libvcllo.so + 0x475512)
                                               #9  0x00007fb6f51090c7 _ZN7desktop7Desktop9ExceptionE17ExceptionCategory (libsofficeapp.so + 0x3c0c7)
                                               #10 0x00007fb6f12b8787 _ZL23VCLExceptionSignal_implPvP13oslSignalInfo (libvcllo.so + 0x8b3787)
                                               #11 0x00007fb6f51e8362 _Z17callSignalHandlerP13oslSignalInfo (libuno_sal.so.3 + 0x19362)
                                               #12 0x00007fb6f520f392 _ZN12_GLOBAL__N_121signalHandlerFunctionEiP9siginfo_tPv (libuno_sal.so.3 + 0x40392)
                                               #13 0x00007fb6f4f1ff30 __restore_rt (libc.so.6 + 0x3ff30)
                                               #14 0x00007fb6f4f6fefc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                                               #15 0x00007fb6f4f1fe86 raise (libc.so.6 + 0x3fe86)
                                               #16 0x00007fb6f4f08935 abort (libc.so.6 + 0x28935)
                                               #17 0x00007fb6f4d00c0b _ZN9__gnu_cxx27__verbose_terminate_handlerEv.cold (libstdc++.so.6 + 0xacc0b)
                                               #18 0x00007fb6f4d1021a _ZN10__cxxabiv111__terminateEPFvvE (libstdc++.so.6 + 0xbc21a)
                                               #19 0x00007fb6f4d10285 _ZSt9terminatev (libstdc++.so.6 + 0xbc285)
                                               #20 0x00007fb6f4d104d7 __cxa_throw (libstdc++.so.6 + 0xbc4d7)
                                               #21 0x00007fb6e88d968a _ZN10dp_manager16ExtensionManager27reinstallDeployedExtensionsEhRKN3rtl8OUStringERKN3com3sun4star3uno9ReferenceINS7_4task13XAbortChannelEEERKNS9_INS7_3ucb19XCommandEnvironmentEEE.cold (libdeployment.so + 0x1f68a)
                                               #22 0x00007fb6f51198f2 _ZN7desktop7Desktop32SynchronizeExtensionRepositoriesEbPS0_ (libsofficeapp.so + 0x4c8f2)
                                               #23 0x00007fb6f510df72 _ZN7desktop7Desktop4MainEv (libsofficeapp.so + 0x40f72)
                                               #24 0x00007fb6f12b9ed6 _Z10ImplSVMainv (libvcllo.so + 0x8b4ed6)
                                               #25 0x00007fb6f5135568 soffice_main (libsofficeapp.so + 0x68568)
                                               #26 0x000000000040106b main (soffice.bin + 0x106b)
                                               #27 0x00007fb6f4f0a10e __libc_start_call_main (libc.so.6 + 0x2a10e)
                                               #28 0x00007fb6f4f0a1c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                                               #29 0x00000000004010a5 _start (soffice.bin + 0x10a5)
...
gotenberg[3474684]: {"level":"error","ts":1729097824.324338,"logger":"api","msg":"convert to PDF: process first start: start process: execute LibreOffice: unix process error: wait for unix process: signal: aborted (core dumped)","trace":"46adfbc3-46fc-435f-9280-5d5d7aa8dae9","remote_ip":"::1","host":"localhost:3000","uri":"/forms/libreoffice/convert","method":"POST","path":"/forms/libreoffice/convert","referer":"","user_agent":"python-httpx/0.27.0","status":500,"latency":7156383196,"latency_human":"7.156383196s","bytes_in":1676669,"bytes_out":21}
```
Unfortunately it discards all stderr to `/dev/null`, as I discovered with `strace`:
```
[pid 3478691] openat(AT_FDCWD</>, "//.execooo1nQd8n", O_RDWR|O_CREAT|O_EXCL, 0600) = -1 EROFS (Read-only file system)
[pid 3478691] write(2</dev/null>, "mkstemp(\"//.execooo1nQd8n\") failed: Read-only file system\n", 58) = 58
[pid 3478691] write(2</dev/null>, "terminate called after throwing an instance of '", 48) = 48
[pid 3478691] write(2</dev/null>, "com::sun::star::deployment::DeploymentException", 47) = 47
```
It tries to write a temp file to `//.execooo1nQd8n`.

Probably somewhere some temp dir didn't get set correctly, so it tries to write to `/`.

CC @pyrox0 from #326372

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349123
