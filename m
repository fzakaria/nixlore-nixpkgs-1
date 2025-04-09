From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/peertube: crash on youtubeDL video import
Date: Wed, 09 Apr 2025 20:27:08 +0000
Message-ID: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The setup of a new peertube instance works flawlessly, but as soon as I try to import a video from YouTube using the import with youtubeDL feature, peertube crashes by systemd-coredump.

### Steps to reproduce

- Setup the peertube instance
- Import a video from youtube

### Expected behaviour

The videos downloads and is accessible from the peertube instance.

### Screenshots

_No response_

### Relevant log output
```console
avril 09 21:56:42 <hostname> peertube[978406]: [peertube.<...>:443] 2025-04-09 21:56:42.310 info: Processing youtubeDL video import in job 3.
avril 09 21:56:42 <hostname> peertube[978406]: [peertube.<...>:443] 2025-04-09 21:56:42.313 info: Importing youtubeDL video https://www.youtube.com/watch?v=FtutLA63Cp8 to /var/lib/peertube/storage/tmp/3b848f63ce256d64234f460e0444a88832f0af060bbe58c71bc5f1a915627110-import
avril 09 21:57:18 <hostname> systemd-coredump[978533]: [🡕] Process 978406 (peertube) of user 958 dumped core.

                                                     Module /nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node without build-id.
                                                     Module libgcc_s.so.1 without build-id.
                                                     Module libstdc++.so.6 without build-id.
                                                     Module libicudata.so.75 without build-id.
                                                     Module libicuuc.so.75 without build-id.
                                                     Module libicui18n.so.75 without build-id.
                                                     Module libz.so.1 without build-id.
                                                     Stack trace of thread 978429:
                                                     #0  0x00007f2b75908d2b fchown (libc.so.6 + 0x108d2b)
                                                     #1  0x00007f2b78d271f0 uv__fs_copyfile (libuv.so.1 + 0x161f0)
                                                     #2  0x00007f2b78d279ca uv__fs_work (libuv.so.1 + 0x169ca)
                                                     #3  0x00007f2b78d1e915 worker (libuv.so.1 + 0xd915)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978406:
                                                     #0  0x00007f2b7591b5d6 epoll_pwait (libc.so.6 + 0x11b5d6)
                                                     #1  0x00007f2b78d38681 uv__io_poll (libuv.so.1 + 0x27681)
                                                     #2  0x00007f2b78d24326 uv_run (libuv.so.1 + 0x13326)
                                                     #3  0x00000000009fe800 _ZN4node13SpinEventLoopEPNS_11EnvironmentE (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x5fe800)
                                                     #4  0x0000000000b2d403 _ZN4node16NodeMainInstance3RunEPiPNS_11EnvironmentE (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x72d403)
                                                     #5  0x0000000000b2d85d _ZN4node16NodeMainInstance3RunEv (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x72d85d)
                                                     #6  0x0000000000a93196 _ZN4node22LoadSnapshotDataAndRunEPPKNS_12SnapshotDataEPKNS_20InitializationResultE (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x693196)
                                                     #7  0x0000000000a977a0 _ZN4node5StartEiPPc (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x6977a0)
                                                     #8  0x00007f2b7582a1fe __libc_start_call_main (libc.so.6 + 0x2a1fe)
                                                     #9  0x00007f2b7582a2b9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a2b9)
                                                     #10 0x00000000009d2a85 _start (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x5d2a85)

                                                     Stack trace of thread 978430:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b75896490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                     #2  0x00007f2b78d331b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                     #3  0x00007f2b78d1ea76 worker (libuv.so.1 + 0xda76)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978424:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b75896490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                     #2  0x00007f2b78d331b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                     #3  0x0000000000b5979b _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x75979b)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978425:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b75896490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                     #2  0x00007f2b78d331b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                     #3  0x0000000000b5979b _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x75979b)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978421:
                                                     #0  0x00007f2b7591b5d6 epoll_pwait (libc.so.6 + 0x11b5d6)
                                                     #1  0x00007f2b78d38681 uv__io_poll (libuv.so.1 + 0x27681)
                                                     #2  0x00007f2b78d24326 uv_run (libuv.so.1 + 0x13326)
                                                     #3  0x0000000000b5f2e7 _ZZN4node23WorkerThreadsTaskRunner20DelayedTaskScheduler5StartEvENUlPvE_4_FUNES2_ (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x75f2e7)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978428:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b75896490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                     #2  0x00007f2b78d331b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                     #3  0x00007f2b78d1ea76 worker (libuv.so.1 + 0xda76)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978431:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b75896490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                     #2  0x00007f2b78d331b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                     #3  0x00007f2b78d1ea76 worker (libuv.so.1 + 0xda76)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978426:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b7589f6c8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x9f6c8)
                                                     #2  0x00007f2b78d33242 uv_sem_wait (libuv.so.1 + 0x22242)
                                                     #3  0x0000000000c0d861 _ZN4node9inspector12_GLOBAL__N_117StartIoThreadMainEPv (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x80d861)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978423:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b75896490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                     #2  0x00007f2b78d331b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                     #3  0x0000000000b5979b _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x75979b)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)

                                                     Stack trace of thread 978422:
                                                     #0  0x00007f2b7589381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                     #1  0x00007f2b75896490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                     #2  0x00007f2b78d331b9 uv_cond_wait (libuv.so.1 + 0x221b9)
                                                     #3  0x0000000000b5979b _ZN4node12_GLOBAL__N_1L20PlatformWorkerThreadEPv (/nix/store/8wq28rxvbkpsqs7j818znjzxnqy4i72c-nodejs-18.20.7/bin/node + 0x75979b)
                                                     #4  0x00007f2b758972e3 start_thread (libc.so.6 + 0x972e3)
                                                     #5  0x00007f2b7591b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                     ELF object binary architecture: AMD x86-64
```
### Additional context

This has been tried in versions `6.3.3` and `7.0.1`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `"nixos-22.11"`
 - channels(ratcornu): `"home-manager"`
 - nixpkgs: `/nix/store/fa0qp5crn30zjiz3c0bxh7fykyfwr4fz-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397475
