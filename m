From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Wed, 10 Jul 2024 16:21:48 +0000
Message-ID: <325857.c2220957725@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2220957725
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to attach netcoredbg to it.  gdb shows:

```(gdb) bt
#0  0x00007ffff7a960ce in __futex_abstimed_wait_common () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
#1  0x00007ffff7a98c20 in pthread_cond_wait@@GLIBC_2.3.2 () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
#2  0x00007ffff780b682 in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#3  0x00007ffff780b28f in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#4  0x00007ffff780fe85 in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#5  0x00007ffff7810143 in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#6  0x00007ffff74a315a in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#7  0x00007ffff749e0a9 in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#8  0x00007ffff75ab643 in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#9  0x00007ffff74a3f2d in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#10 0x00007ffff749c985 in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#11 0x00007ffff7772132 in ?? () from target:/nix/store/m9dbas0s0a0lfgha03hb85cnb3r82bf2-dotnet-sdk-8.0.303/shared/Microsoft.NETCore.App/8.0.7/libcoreclr.so
#12 0x00007fff7845736e in ?? ()
#13 0x00007fffffffae60 in ?? ()
#14 0x00007fff78461ee2 in ?? ()
#15 0x00007fffffffade0 in ?? ()
#16 0x00007ffff7ea40e0 in ?? ()
#17 0x00007fbf6a01c750 in ?? ()
#18 0x00007fbf6a01c728 in ?? ()
#19 0x0000000000000001 in ?? ()
#20 0x0000000000000000 in ?? ()
(gdb) info threads
  Id   Target Id                                            Frame
* 1    Thread 0x7ffff7ea3740 (LWP 500019) "dotnet"          0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  2    Thread 0x7ffff4a006c0 (LWP 500024) "dotnet-ust"      0x00007ffff7b16ded in syscall () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  3    Thread 0x7ffff40006c0 (LWP 500025) "dotnet-ust"      0x00007ffff7b16ded in syscall () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  4    Thread 0x7ffff36006c0 (LWP 500026) ".NET SynchManag" 0x00007ffff7b0ad1f in poll () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  5    Thread 0x7ffff2c006c0 (LWP 500028) ".NET EventPipe"  0x00007ffff7b0ad1f in poll () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  6    Thread 0x7ffff22006c0 (LWP 500031) ".NET DebugPipe"  0x00007ffff7b0a9e0 in open64 () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  7    Thread 0x7ffff18006c0 (LWP 500032) ".NET Debugger"   0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  8    Thread 0x7ffff0e006c0 (LWP 500033) ".NET Finalizer"  0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  9    Thread 0x7fffea2006c0 (LWP 500049) ".NET Long Runni" 0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  10   Thread 0x7fffe98006c0 (LWP 500050) ".NET TP Worker"  0x00007ffff7b0ad1f in poll () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  11   Thread 0x7ffff41236c0 (LWP 500051) ".NET TP Gate"    0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  12   Thread 0x7fffdfe006c0 (LWP 500053) ".NET Timer"      0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  13   Thread 0x7ffff40d66c0 (LWP 500054) ".NET TP Wait"    0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  14   Thread 0x7fff73e006c0 (LWP 500056) ".NET Sockets"    0x00007ffff7b1951e in epoll_wait () from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  15   Thread 0x7fff72a006c0 (LWP 500065) ".NET Long Runni" 0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  16   Thread 0x7fbed30006c0 (LWP 505230) "EventPumpThread" 0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  17   Thread 0x7fbed26006c0 (LWP 505231) "NonParallelWork" 0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  18   Thread 0x7fff714006c0 (LWP 544776) "CPU.BackgroundT" 0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  19   Thread 0x7fbec9c006c0 (LWP 1279958) ".NET TP Worker" 0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
  20   Thread 0x7fff70a006c0 (LWP 1306789) ".NET TP Worker" 0x00007ffff7a960ce in __futex_abstimed_wait_common ()
   from target:/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
```
