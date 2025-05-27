From: "gianmarcogg03" <gianmarcogg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/peertube: constant crashes on random features
Date: Tue, 27 May 2025 20:12:49 +0000
Message-ID: <411519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411519
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading to NixOS 25.05 and thus to Peertube 7.0.1, Peertube keeps crashing when I go on certain pages or try to use certain features (e.g.: opening someone's channel, installing plugins, clearing notifications), although it doesn't crash every single time I do one of those things. The journalctl leaves a stack trace.

### Steps to reproduce

1. Upgrade to Peertube 7.0.1;
2. Try to do anything like as described in the parenthesis above.

### Expected behaviour

Things should work without crashing.

### Screenshots

![Image](https://github.com/user-attachments/assets/9e4177e9-bbf1-4467-ac94-429d1eab70cb)

### Relevant log output

```console
mag 27 22:07:36 artemis systemd-coredump[2612091]: Process 2611870 (peertube) of user 992 dumped core.
                                                   
                                                   Module /nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node without build-id.
                                                   Module libicudata.so.76 without build-id.
                                                   Module libgcc_s.so.1 without build-id.
                                                   Module libstdc++.so.6 without build-id.
                                                   Module libicuuc.so.76 without build-id.
                                                   Module libicui18n.so.76 without build-id.
                                                   Module libz.so.1 without build-id.
                                                   Stack trace of thread 2611890:
                                                   #0  0x00007fe9dbf097ab fchown (libc.so.6 + 0x1097ab)
                                                   #1  0x00007fe9dd6c31f0 uv__fs_copyfile (libuv.so.1 + 0x161f0)
                                                   #2  0x00007fe9dd6c39ca uv__fs_work (libuv.so.1 + 0x169ca)
                                                   #3  0x00007fe9dd6ba915 worker (libuv.so.1 + 0xd915)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611870:
                                                   #0  0x00007fe9dbf1c096 epoll_pwait (libc.so.6 + 0x11c096)
                                                   #1  0x00007fe9dd6d4681 uv__io_poll (libuv.so.1 + 0x27681)
                                                   #2  0x00007fe9dd6c0326 uv_run (libuv.so.1 + 0x13326)
                                                   #3  0x0000000000b1d6d3 _ZN4node21SpinEventLoopInternalEPNS_11EnvironmentE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x71d6d3)
                                                   #4  0x0000000000c7785a _ZN4node16NodeMainInstance3RunEPNS_8ExitCodeEPNS_11EnvironmentE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x87785a)
                                                   #5  0x0000000000c77c5c _ZN4node16NodeMainInstance3RunEv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x877c5c)
                                                   #6  0x0000000000bd4472 _ZN4node5StartEiPPc (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x7d4472)
                                                   #7  0x00007fe9dbe2a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                                                   #8  0x00007fe9dbe2a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                                                   #9  0x0000000000ae5495 _start (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x6e5495)
                                                   
                                                   Stack trace of thread 2611884:
                                                   #0  0x00007fe9dbe9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007fe9dbe97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                                                   #2  0x00007fe9dd6cf1b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                   #3  0x0000000000ca56bb _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x8a56bb)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611883:
                                                   #0  0x00007fe9dbe9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007fe9dbe97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                                                   #2  0x00007fe9dd6cf1b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                   #3  0x0000000000ca56bb _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x8a56bb)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611885:
                                                   #0  0x0000000001f14449 _ZNK2v88internal8compiler15LoadElimination13AbstractState8AddFieldEPNS1_4NodeENS2_10IndexRangeENS2_9FieldInfoEPNS0_4ZoneE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x1b14449)
                                                   #1  0x0000000001f16362 _ZN2v88internal8compiler15LoadElimination15ReduceLoadFieldEPNS1_4NodeERKNS1_11FieldAccessE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x1b16362)
                                                   #2  0x0000000001c03c7a _ZN2v88internal8compiler7Reducer6ReduceEPNS1_4NodeEPNS1_18ObserveNodeManagerE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x1803c7a)
                                                   #3  0x0000000001c8af7f _ZN2v88internal8compiler12_GLOBAL__N_121SourcePositionWrapper6ReduceEPNS1_4NodeE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x188af7f)
                                                   #4  0x0000000001c03c7a _ZN2v88internal8compiler7Reducer6ReduceEPNS1_4NodeEPNS1_18ObserveNodeManagerE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x1803c7a)
                                                   #5  0x0000000001c03e5d _ZN2v88internal8compiler12GraphReducer6ReduceEPNS1_4NodeE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x1803e5d)
                                                   #6  0x0000000001c0556b _ZN2v88internal8compiler12GraphReducer9ReduceTopEv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x180556b)
                                                   #7  0x0000000001c05798 _ZN2v88internal8compiler12GraphReducer10ReduceNodeEPNS1_4NodeE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x1805798)
                                                   #8  0x0000000001ca1185 _ZN2v88internal8compiler20LoadEliminationPhase3RunEPNS1_12PipelineDataEPNS0_4ZoneE.isra.0 (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x18a1185)
                                                   #9  0x0000000001ca7b31 _ZN2v88internal8compiler12PipelineImpl13OptimizeGraphEPNS1_7LinkageE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x18a7b31)
                                                   #10 0x0000000001ca80df _ZN2v88internal8compiler22PipelineCompilationJob14ExecuteJobImplEPNS0_16RuntimeCallStatsEPNS0_12LocalIsolateE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x18a80df)
                                                   #11 0x0000000000f43d0b _ZN2v88internal23OptimizedCompilationJob10ExecuteJobEPNS0_16RuntimeCallStatsEPNS0_12LocalIsolateE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0xb43d0b)
                                                   #12 0x0000000000f7b4c1 _ZN2v88internal27OptimizingCompileDispatcher11CompileNextEPNS0_22TurbofanCompilationJobEPNS0_12LocalIsolateE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0xb7b4c1)
                                                   #13 0x0000000000f7b86e _ZN2v88internal27OptimizingCompileDispatcher11CompileTask11RunInternalEv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0xb7b86e)
                                                   #14 0x0000000000ca574e _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x8a574e)
                                                   #15 0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #16 0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611882:
                                                   #0  0x00007fe9dbf1c096 epoll_pwait (libc.so.6 + 0x11c096)
                                                   #1  0x00007fe9dd6d4681 uv__io_poll (libuv.so.1 + 0x27681)
                                                   #2  0x00007fe9dd6c0326 uv_run (libuv.so.1 + 0x13326)
                                                   #3  0x0000000000caafbb _ZZN4node23WorkerThreadsTaskRunner20DelayedTaskScheduler5StartEvENUlPvE_4_FUNES2_ (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x8aafbb)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611886:
                                                   #0  0x00007fe9dbe9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007fe9dbe97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                                                   #2  0x00007fe9dd6cf1b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                   #3  0x0000000000ca56bb _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x8a56bb)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611887:
                                                   #0  0x00007fe9dbe9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007fe9dbea0268 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa0268)
                                                   #2  0x00007fe9dd6cf242 uv_sem_wait (libuv.so.1 + 0x22242)
                                                   #3  0x0000000000d80d01 _ZN4node9inspector12_GLOBAL__N_117StartIoThreadMainEPv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x980d01)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611888:
                                                   #0  0x00007fe9dbe9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007fe9dbe97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                                                   #2  0x00007fe9dd6cf1b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                   #3  0x00007fe9dd6baa76 worker (libuv.so.1 + 0xda76)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2612089:
                                                   #0  0x00007fe9dbf1c096 epoll_pwait (libc.so.6 + 0x11c096)
                                                   #1  0x00007fe9dd6d4681 uv__io_poll (libuv.so.1 + 0x27681)
                                                   #2  0x00007fe9dd6c0326 uv_run (libuv.so.1 + 0x13326)
                                                   #3  0x0000000000b1d6d3 _ZN4node21SpinEventLoopInternalEPNS_11EnvironmentE (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x71d6d3)
                                                   #4  0x0000000000d3eb5c _ZN4node6worker6Worker3RunEv (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x93eb5c)
                                                   #5  0x0000000000d3f29d _ZZN4node6worker6Worker11StartThreadERKN2v820FunctionCallbackInfoINS2_5ValueEEEENUlPvE_4_FUNES8_ (/nix/store/4qx33yfkway214mhlgq3ph4gnfdp32ah-nodejs-20.19.2/bin/node + 0x93f29d)
                                                   #6  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #7  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611889:
                                                   #0  0x00007fe9dbe9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007fe9dbe97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                                                   #2  0x00007fe9dd6cf1b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                   #3  0x00007fe9dd6baa76 worker (libuv.so.1 + 0xda76)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   
                                                   Stack trace of thread 2611891:
                                                   #0  0x00007fe9dbe9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007fe9dbe97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                                                   #2  0x00007fe9dd6cf1b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                   #3  0x00007fe9dd6baa76 worker (libuv.so.1 + 0xda76)
                                                   #4  0x00007fe9dbe97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #5  0x00007fe9dbf1bb94 __clone (libc.so.6 + 0x11bb94)
                                                   ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 25.05 (Warbler), 25.05.802216.55d1f923c480`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/5zf6dmmp2pqg6dyjr32yb6gldnhg13rv-nixos-25.05/nixos`

### Notify maintainers

@immae @Izorkin @stevenroose 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411519
