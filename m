From: "developomp" <developomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anytype: Segfault on launch
Date: Fri, 28 Feb 2025 11:09:06 +0000
Message-ID: <385772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385772
X-GitHub-Login: developomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Launching anytype results in a segfault instead of opening a GUI.

### Steps to reproduce

1. Install `anytype` system package.
2. Launch `anytype`


### Expected behaviour

The desktop application opens a GUI.

### Screenshots

_No response_

### Relevant log output

Launching the program in CLI did not yield any useful log. Below is a coredump log from `journalctl`.

```console
Feb 28 20:03:13 desktop systemd-coredump[9700]: [🡕] Process 9676 (.electron-wrapp) of user 1000 dumped core.

                                                Module libgpg-error.so.0 without build-id.
                                                Module libgcrypt.so.20 without build-id.
                                                Module libstdc++.so.6 without build-id.
                                                Module keytar.node without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libdatrie.so.1 without build-id.
                                                Module libxml2.so.2 without build-id.
                                                Module libjson-glib-1.0.so.0 without build-id.
                                                Module libjpeg.so.62 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libgraphite2.so.3 without build-id.
                                                Module libXinerama.so.1 without build-id.
                                                Module libXcursor.so.1 without build-id.
                                                Module libgmp.so.10 without build-id.
                                                Module libhogweed.so.6 without build-id.
                                                Module libnettle.so.8 without build-id.
                                                Module libtasn1.so.6 without build-id.
                                                Module libunistring.so.5 without build-id.
                                                Module libidn2.so.0 without build-id.
                                                Module libp11-kit.so.0 without build-id.
                                                Module libssp.so.0 without build-id.
                                                Module libcap.so.2 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libxcb-shm.so.0 without build-id.
                                                Module libxcb-render.so.0 without build-id.
                                                Module libXrender.so.1 without build-id.
                                                Module libfreetype.so.6 without build-id.
                                                Module libpng16.so.16 without build-id.
                                                Module libthai.so.0 without build-id.
                                                Module libtinysparql-3.0.so.0 without build-id.
                                                Module libXi.so.6 without build-id.
                                                Module libepoxy.so.0 without build-id.
                                                Module libfribidi.so.0 without build-id.
                                                Module libfontconfig.so.1 without build-id.
                                                Module libpangoft2-1.0.so.0 without build-id.
                                                Module libharfbuzz.so.0 without build-id.
                                                Module libpangocairo-1.0.so.0 without build-id.
                                                Module libgnutls.so.30 without build-id.
                                                Module libavahi-client.so.3 without build-id.
                                                Module libavahi-common.so.3 without build-id.
                                                Module libplc4.so without build-id.
                                                Module libplds4.so without build-id.
                                                Module libselinux.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module libpcre2-8.so.0 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libasound.so.2 without build-id.
                                                Module libxkbcommon.so.0 without build-id.
                                                Module libxcb.so.1 without build-id.
                                                Module libexpat.so.1 without build-id.
                                                Module libgbm.so.1 without build-id.
                                                Module libXrandr.so.2 without build-id.
                                                Module libXfixes.so.3 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libXcomposite.so.1 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libpango-1.0.so.0 without build-id.
                                                Module libcups.so.2 without build-id.
                                                Module libnspr4.so without build-id.
                                                Module libsmime3.so without build-id.
                                                Module libnssutil3.so without build-id.
                                                Module libnss3.so without build-id.
                                                Stack trace of thread 9676:
                                                #0  0x000055ee3bd611af n/a (n/a + 0x0)
                                                #1  0x000055ee3bd7405a n/a (n/a + 0x0)
                                                #2  0x000055ee3bd40df0 n/a (n/a + 0x0)
                                                #3  0x000055ee3bd722a4 n/a (n/a + 0x0)
                                                #4  0x000055ee3385685e n/a (n/a + 0x0)
                                                #5  0x000055ee33854a0b n/a (n/a + 0x0)
                                                #6  0x000055ee33854a0b n/a (n/a + 0x0)
                                                #7  0x000055ee33854a0b n/a (n/a + 0x0)
                                                #8  0x000055ee93898f7c n/a (n/a + 0x0)
                                                #9  0x000055ee93896cf0 n/a (n/a + 0x0)
                                                #10 0x000055ee938a3e02 n/a (n/a + 0x0)
                                                #11 0x000055ee938a4243 n/a (n/a + 0x0)
                                                #12 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #13 0x000055ee9389cf1a n/a (n/a + 0x0)
                                                #14 0x000055ee9389ddf2 n/a (n/a + 0x0)
                                                #15 0x000055ee93898f7c n/a (n/a + 0x0)
                                                #16 0x000055ee93896cf0 n/a (n/a + 0x0)
                                                #17 0x000055ee938a3e02 n/a (n/a + 0x0)
                                                #18 0x000055ee938a4243 n/a (n/a + 0x0)
                                                #19 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #20 0x000055ee9389cf1a n/a (n/a + 0x0)
                                                #21 0x000055ee9389ddf2 n/a (n/a + 0x0)
                                                #22 0x000055ee93898f7c n/a (n/a + 0x0)
                                                #23 0x000055ee93896cf0 n/a (n/a + 0x0)
                                                #24 0x000055ee938a3e02 n/a (n/a + 0x0)
                                                #25 0x000055ee938a4243 n/a (n/a + 0x0)
                                                #26 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #27 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #28 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #29 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #30 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #31 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #32 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #33 0x000055ee9384af0e n/a (n/a + 0x0)
                                                #34 0x000055ee3385261c n/a (n/a + 0x0)
                                                #35 0x000055ee3385235f n/a (n/a + 0x0)
                                                #36 0x000055ee35216785 n/a (n/a + 0x0)
                                                #37 0x000055ee35216346 n/a (n/a + 0x0)
                                                #38 0x000055ee350f2cf2 n/a (n/a + 0x0)
                                                #39 0x000055ee3bd53f39 n/a (n/a + 0x0)
                                                #40 0x000055ee35663984 n/a (n/a + 0x0)
                                                #41 0x000055ee350e1b32 n/a (n/a + 0x0)
                                                #42 0x000055ee3bd55a8a n/a (n/a + 0x0)
                                                #43 0x000055ee3385685e n/a (n/a + 0x0)
                                                #44 0x000055ee33854a0b n/a (n/a + 0x0)
                                                #45 0x000055ee338969af n/a (n/a + 0x0)
                                                #46 0x000055ee339781ea n/a (n/a + 0x0)
                                                #47 0x000055ee33884dc0 n/a (n/a + 0x0)
                                                #48 0x000055ee3385255f n/a (n/a + 0x0)
                                                #49 0x000055ee352165ee n/a (n/a + 0x0)
                                                #50 0x000055ee352174ba n/a (n/a + 0x0)
                                                #51 0x000055ee35217635 n/a (n/a + 0x0)
                                                #52 0x000055ee352473d3 n/a (n/a + 0x0)
                                                #53 0x000055ee3bcee833 n/a (n/a + 0x0)
                                                #54 0x000055ee3bcee70e n/a (n/a + 0x0)
                                                #55 0x000055ee3be423a4 n/a (n/a + 0x0)
                                                #56 0x000055ee3be41174 n/a (n/a + 0x0)
                                                #57 0x000055ee33c360f8 n/a (n/a + 0x0)
                                                #58 0x000055ee33c46b73 n/a (n/a + 0x0)
                                                #59 0x000055ee33c36615 n/a (n/a + 0x0)
                                                #60 0x000055ee33dd7a33 n/a (n/a + 0x0)
                                                #61 0x000055ee33d2db56 n/a (n/a + 0x0)
                                                #62 0x000055ee363b9e24 n/a (n/a + 0x0)
                                                #63 0x000055ee363bd86f n/a (n/a + 0x0)

                                                Stack trace of thread 9684:
                                                #0  0x00007f7ab331b7de epoll_wait (libc.so.6 + 0x11b7de)
                                                #1  0x000055ee3796ed04 n/a (n/a + 0x0)
                                                #2  0x000055ee3796ea94 n/a (n/a + 0x0)
                                                #3  0x000055ee37915fd1 n/a (n/a + 0x0)
                                                #4  0x000055ee378d594e n/a (n/a + 0x0)
                                                #5  0x000055ee37937c18 n/a (n/a + 0x0)
                                                #6  0x000055ee3792302d n/a (n/a + 0x0)
                                                #7  0x000055ee37937e12 n/a (n/a + 0x0)
                                                #8  0x000055ee3794ceec n/a (n/a + 0x0)
                                                #9  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #10 0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9685:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab32967b5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x967b5)
                                                #2  0x000055ee3794c768 n/a (n/a + 0x0)
                                                #3  0x000055ee37972f93 n/a (n/a + 0x0)
                                                #4  0x000055ee378f122d n/a (n/a + 0x0)
                                                #5  0x000055ee3792f3fd n/a (n/a + 0x0)
                                                #6  0x000055ee3792f43b n/a (n/a + 0x0)
                                                #7  0x000055ee37930103 n/a (n/a + 0x0)
                                                #8  0x000055ee3792fdcd n/a (n/a + 0x0)
                                                #9  0x000055ee3792fce3 n/a (n/a + 0x0)
                                                #10 0x000055ee3794ceec n/a (n/a + 0x0)
                                                #11 0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #12 0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9683:
                                                #0  0x00007f7ab33030df wait4 (libc.so.6 + 0x1030df)
                                                #1  0x000055ee37966998 n/a (n/a + 0x0)
                                                #2  0x000055ee37966782 n/a (n/a + 0x0)
                                                #3  0x000055ee379681b0 n/a (n/a + 0x0)
                                                #4  0x000055ee3794ceec n/a (n/a + 0x0)
                                                #5  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #6  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9687:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab32967b5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x967b5)
                                                #2  0x000055ee3794c768 n/a (n/a + 0x0)
                                                #3  0x000055ee37972f93 n/a (n/a + 0x0)
                                                #4  0x000055ee378f122d n/a (n/a + 0x0)
                                                #5  0x000055ee3792f3fd n/a (n/a + 0x0)
                                                #6  0x000055ee3792f43b n/a (n/a + 0x0)
                                                #7  0x000055ee37930103 n/a (n/a + 0x0)
                                                #8  0x000055ee3792fdfd n/a (n/a + 0x0)
                                                #9  0x000055ee3792fcf7 n/a (n/a + 0x0)
                                                #10 0x000055ee3794ceec n/a (n/a + 0x0)
                                                #11 0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #12 0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9686:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab32967b5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x967b5)
                                                #2  0x000055ee3794c768 n/a (n/a + 0x0)
                                                #3  0x000055ee37972f93 n/a (n/a + 0x0)
                                                #4  0x000055ee378f122d n/a (n/a + 0x0)
                                                #5  0x000055ee3792f3fd n/a (n/a + 0x0)
                                                #6  0x000055ee3792f43b n/a (n/a + 0x0)
                                                #7  0x000055ee37930103 n/a (n/a + 0x0)
                                                #8  0x000055ee3792fdcd n/a (n/a + 0x0)
                                                #9  0x000055ee3792fce3 n/a (n/a + 0x0)
                                                #10 0x000055ee3794ceec n/a (n/a + 0x0)
                                                #11 0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #12 0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9691:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee33c423c9 n/a (n/a + 0x0)
                                                #3  0x000055ee3be42d59 n/a (n/a + 0x0)
                                                #4  0x000055ee3be40b8b n/a (n/a + 0x0)
                                                #5  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #6  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9690:
                                                #0  0x00007f7ab331b5d6 epoll_pwait (libc.so.6 + 0x11b5d6)
                                                #1  0x000055ee33c46d32 n/a (n/a + 0x0)
                                                #2  0x000055ee33c36615 n/a (n/a + 0x0)
                                                #3  0x000055ee3be42af1 n/a (n/a + 0x0)
                                                #4  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #5  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9692:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee33c423c9 n/a (n/a + 0x0)
                                                #3  0x000055ee3be42d59 n/a (n/a + 0x0)
                                                #4  0x000055ee3be40b8b n/a (n/a + 0x0)
                                                #5  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #6  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9689:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee3794c646 n/a (n/a + 0x0)
                                                #3  0x000055ee37972ffc n/a (n/a + 0x0)
                                                #4  0x000055ee378f10f5 n/a (n/a + 0x0)
                                                #5  0x000055ee378aea3b n/a (n/a + 0x0)
                                                #6  0x000055ee37915fd1 n/a (n/a + 0x0)
                                                #7  0x000055ee378d594e n/a (n/a + 0x0)
                                                #8  0x000055ee37937c18 n/a (n/a + 0x0)
                                                #9  0x000055ee37937e12 n/a (n/a + 0x0)
                                                #10 0x000055ee3794ceec n/a (n/a + 0x0)
                                                #11 0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #12 0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9677:
                                                #0  0x00007f7ab330cd4f __poll (libc.so.6 + 0x10cd4f)
                                                #1  0x000055ee36ae5360 n/a (n/a + 0x0)
                                                #2  0x000055ee3794ceec n/a (n/a + 0x0)
                                                #3  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #4  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9688:
                                                #0  0x00007f7ab331b7de epoll_wait (libc.so.6 + 0x11b7de)
                                                #1  0x000055ee3796ed04 n/a (n/a + 0x0)
                                                #2  0x000055ee3796ea94 n/a (n/a + 0x0)
                                                #3  0x000055ee37915fd1 n/a (n/a + 0x0)
                                                #4  0x000055ee378d594e n/a (n/a + 0x0)
                                                #5  0x000055ee37937c18 n/a (n/a + 0x0)
                                                #6  0x000055ee363be4df n/a (n/a + 0x0)
                                                #7  0x000055ee37937e12 n/a (n/a + 0x0)
                                                #8  0x000055ee3794ceec n/a (n/a + 0x0)
                                                #9  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #10 0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9693:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee33c423c9 n/a (n/a + 0x0)
                                                #3  0x000055ee3be42d59 n/a (n/a + 0x0)
                                                #4  0x000055ee3be40b8b n/a (n/a + 0x0)
                                                #5  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #6  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9695:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee33c423c9 n/a (n/a + 0x0)
                                                #3  0x000055ee33c32bd3 n/a (n/a + 0x0)
                                                #4  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #5  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9696:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee33c423c9 n/a (n/a + 0x0)
                                                #3  0x000055ee33c32bd3 n/a (n/a + 0x0)
                                                #4  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #5  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9694:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab329f6c8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x9f6c8)
                                                #2  0x000055ee33c42206 n/a (n/a + 0x0)
                                                #3  0x000055ee3bf1e0bc n/a (n/a + 0x0)
                                                #4  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #5  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9697:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee33c423c9 n/a (n/a + 0x0)
                                                #3  0x000055ee33c32bd3 n/a (n/a + 0x0)
                                                #4  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #5  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)

                                                Stack trace of thread 9698:
                                                #0  0x00007f7ab329381e __futex_abstimed_wait_common (libc.so.6 + 0x9381e)
                                                #1  0x00007f7ab3296490 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96490)
                                                #2  0x000055ee33c423c9 n/a (n/a + 0x0)
                                                #3  0x000055ee33c32bd3 n/a (n/a + 0x0)
                                                #4  0x00007f7ab32972e3 start_thread (libc.so.6 + 0x972e3)
                                                #5  0x00007f7ab331b2fc __clone3 (libc.so.6 + 0x11b2fc)
                                                ELF object binary architecture: AMD x86-64
Feb 28 20:03:13 desktop systemd[1]: systemd-coredump@3-9699-0.service: Deactivated successfully.
Feb 28 20:03:13 desktop systemd[1]: systemd-coredump@3-9699-0.service: Consumed 741ms CPU time, 810.3M memory peak, 6M written to disk.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@running-grass @autrimpo 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385772
