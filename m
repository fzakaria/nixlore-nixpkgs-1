From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack 4.38.121 causes SIGTRAP on NixOS (amd64)
Date: Mon, 20 May 2024 19:22:23 +0000
Message-ID: <313206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313206
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Slack reproducibly crashes:
```
           PID: 9927 (slack)
           UID: 1001 (abbe)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Mon 2024-05-20 18:53:09 UTC (27min ago)
  Command Line: $'/nix/store/fdxvibbzlpdi14xa79xdigzndxnjyqrb-slack-4.38.121/lib/slack/slack -s'
    Executable: /nix/store/fdxvibbzlpdi14xa79xdigzndxnjyqrb-slack-4.38.121/lib/slack/slack
 Control Group: /user.slice/user-1001.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1001.slice
       Session: 2
     Owner UID: 1001 (abbe)
       Boot ID: 3751f429b9634404b34a7f88443a5ff4
    Machine ID: 5f8463e7049747038c2e888c33d238dc
      Hostname: chateau
       Storage: /var/lib/systemd/coredump/core.slack.1001.3751f429b9634404b34a7f88443a5ff4.9927.1716231189000000.zst (present)
  Size on Disk: 14.9M
       Message: Process 9927 (slack) of user 1001 dumped core.
                
                Module libnssckbi.so without build-id.
                Module libfreeblpriv3.so without build-id.
                Module libsoftokn3.so without build-id.
                Module libxkbfile.so.1 without build-id.
                Module libudev.so.1 without build-id.
                Module libdconfsettings.so without build-id.
                Module libncursesw.so.6 without build-id.
                Module libstdc++.so.6 without build-id.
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
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libpng16.so.16 without build-id.
                Module libthai.so.0 without build-id.
                Module libtracker-sparql-3.0.so.0 without build-id.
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
                Module libsystemd.so.0 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libasound.so.2 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module libcups.so.2 without build-id.
                Module libnspr4.so without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Stack trace of thread 9927:
                #0  0x0000645e31ef6dc5 n/a (slack + 0x2641dc5)
                #1  0x0000645e31d09c65 n/a (slack + 0x2454c65)
                #2  0x0000645e31ca46e0 n/a (slack + 0x23ef6e0)
                #3  0x0000645e371352d5 n/a (slack + 0x78802d5)
                #4  0x0000645e3713b068 n/a (slack + 0x7886068)
                #5  0x0000645e37137ada n/a (slack + 0x7882ada)
                #6  0x0000645e3713b085 n/a (slack + 0x7886085)
                #7  0x0000645e37137ada n/a (slack + 0x7882ada)
                #8  0x0000645e3713bf16 n/a (slack + 0x7886f16)
                #9  0x0000645e36fe07f3 n/a (slack + 0x772b7f3)
                #10 0x0000645e369473e9 n/a (slack + 0x70923e9)
                #11 0x0000645e368fe2a6 n/a (slack + 0x70492a6)
                #12 0x0000645e368ed739 n/a (slack + 0x7038739)
                #13 0x0000645e368ed410 n/a (slack + 0x7038410)
                #14 0x0000645e36a0af39 n/a (slack + 0x7155f39)
                #15 0x0000645e36a0b7e6 n/a (slack + 0x71567e6)
                #16 0x0000645e355dfd4f n/a (slack + 0x5d2ad4f)
                #17 0x0000645e355fc59d n/a (slack + 0x5d4759d)
                #18 0x0000645e355fcb8c n/a (slack + 0x5d47b8c)
                #19 0x0000645e3565fbde n/a (slack + 0x5daabde)
                #20 0x00007ee0c00a0f44 g_main_dispatch (libglib-2.0.so.0 + 0x5bf44)
                #21 0x00007ee0c00a3fc7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5efc7)
                #22 0x00007ee0c00a45bc g_main_context_iteration (libglib-2.0.so.0 + 0x5f5bc)
                #23 0x0000645e3565f285 n/a (slack + 0x5daa285)
                #24 0x0000645e355fd2dd n/a (slack + 0x5d482dd)
                #25 0x0000645e355c279d n/a (slack + 0x5d0d79d)
                #26 0x0000645e345d805f n/a (slack + 0x4d2305f)
                #27 0x0000645e345d9eb2 n/a (slack + 0x4d24eb2)
                #28 0x0000645e345d5509 n/a (slack + 0x4d20509)
                #29 0x0000645e320238a4 n/a (slack + 0x276e8a4)
                #30 0x0000645e3202509e n/a (slack + 0x277009e)
                #31 0x0000645e32024eb6 n/a (slack + 0x276feb6)
                #32 0x0000645e3202287b n/a (slack + 0x276d87b)
                #33 0x0000645e32022980 n/a (slack + 0x276d980)
                #34 0x0000645e31d08928 n/a (slack + 0x2453928)
                #35 0x00007ee0beb2c10e __libc_start_call_main (libc.so.6 + 0x2a10e)
                #36 0x00007ee0beb2c1c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                #37 0x0000645e318fd02a _start (slack + 0x204802a)
                
                Stack trace of thread 9934:
                #0  0x00007ee0bebf5577 wait4 (libc.so.6 + 0xf3577)
                #1  0x0000645e3564efb0 n/a (slack + 0x5d99fb0)
                #2  0x0000645e356509d0 n/a (slack + 0x5d9b9d0)
                #3  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9942:
                #0  0x00007ee0bec0e027 recvmsg (libc.so.6 + 0x10c027)
                #1  0x0000645e3597f64f n/a (slack + 0x60ca64f)
                #2  0x0000645e3205a1fd n/a (slack + 0x27a51fd)
                #3  0x0000645e3565928b n/a (slack + 0x5da428b)
                #4  0x0000645e35658c27 n/a (slack + 0x5da3c27)
                #5  0x0000645e355fd2dd n/a (slack + 0x5d482dd)
                #6  0x0000645e355c279d n/a (slack + 0x5d0d79d)
                #7  0x0000645e35621708 n/a (slack + 0x5d6c708)
                #8  0x0000645e345dab5f n/a (slack + 0x4d25b5f)
                #9  0x0000645e35621912 n/a (slack + 0x5d6c912)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9953:
                #0  0x0000645e33e5f73f n/a (slack + 0x45aa73f)
                #1  0x0000645e34053b3e n/a (slack + 0x479eb3e)
                #2  0x0000645e3405990c n/a (slack + 0x47a490c)
                #3  0x0000645e34057856 n/a (slack + 0x47a2856)
                #4  0x0000645e34052593 n/a (slack + 0x479d593)
                #5  0x0000645e340524d7 n/a (slack + 0x479d4d7)
                #6  0x0000645e33d32b5e n/a (slack + 0x447db5e)
                #7  0x0000645e33d2cd79 n/a (slack + 0x4477d79)
                #8  0x0000645e33d2c5af n/a (slack + 0x44775af)
                #9  0x0000645e331bbf1b n/a (slack + 0x3906f1b)
                #10 0x0000645e331fbd17 n/a (slack + 0x3946d17)
                #11 0x0000645e331fcf83 n/a (slack + 0x3947f83)
                #12 0x0000645e3991a68c n/a (slack + 0xa06568c)
                #13 0x0000645e39915f15 n/a (slack + 0xa060f15)
                #14 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #15 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9928:
                #0  0x00007ee0bebfe62f __poll (libc.so.6 + 0xfc62f)
                #1  0x0000645e34c670c0 n/a (slack + 0x53b20c0)
                #2  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #3  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #4  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9943:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e35633ca5 n/a (slack + 0x5d7eca5)
                #3  0x0000645e3565baff n/a (slack + 0x5da6aff)
                #4  0x0000645e355dc9bc n/a (slack + 0x5d279bc)
                #5  0x0000645e3559ba84 n/a (slack + 0x5ce6a84)
                #6  0x0000645e355fd2dd n/a (slack + 0x5d482dd)
                #7  0x0000645e355c279d n/a (slack + 0x5d0d79d)
                #8  0x0000645e35621708 n/a (slack + 0x5d6c708)
                #9  0x0000645e35621912 n/a (slack + 0x5d6c912)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9938:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a73d n/a (slack + 0x5d6573d)
                #9  0x0000645e3561a631 n/a (slack + 0x5d65631)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9950:
                #0  0x00007ee0bec0c086 epoll_pwait (libc.so.6 + 0x10a086)
                #1  0x0000645e31d05d99 n/a (slack + 0x2450d99)
                #2  0x0000645e31cf5725 uv_run (slack + 0x2440725)
                #3  0x0000645e3991810c n/a (slack + 0xa06310c)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9952:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e31d01449 uv_cond_wait (slack + 0x244c449)
                #3  0x0000645e39915f6c n/a (slack + 0xa060f6c)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9951:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e31d01449 uv_cond_wait (slack + 0x244c449)
                #3  0x0000645e39915f6c n/a (slack + 0xa060f6c)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9956:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e31d01449 uv_cond_wait (slack + 0x244c449)
                #3  0x0000645e31cf1cc3 n/a (slack + 0x243ccc3)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9957:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e31d01449 uv_cond_wait (slack + 0x244c449)
                #3  0x0000645e31cf1cc3 n/a (slack + 0x243ccc3)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9958:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e31d01449 uv_cond_wait (slack + 0x244c449)
                #3  0x0000645e31cf1cc3 n/a (slack + 0x243ccc3)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9964:
                #0  0x00007ee0bec09d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007ee0c00fed10 g_cond_wait (libglib-2.0.so.0 + 0xb9d10)
                #2  0x00007ee0c006d0ab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x280ab)
                #3  0x00007ee0c00d1b72 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8cb72)
                #4  0x00007ee0c00d13ad g_thread_proxy (libglib-2.0.so.0 + 0x8c3ad)
                #5  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9965:
                #0  0x00007ee0bebfe62f __poll (libc.so.6 + 0xfc62f)
                #1  0x00007ee0c00a3f1f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5ef1f)
                #2  0x00007ee0c00a45bc g_main_context_iteration (libglib-2.0.so.0 + 0x5f5bc)
                #3  0x00007ee0c00a4601 glib_worker_main (libglib-2.0.so.0 + 0x5f601)
                #4  0x00007ee0c00d13ad g_thread_proxy (libglib-2.0.so.0 + 0x8c3ad)
                #5  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9966:
                #0  0x00007ee0bec09d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007ee0c00feebc g_cond_wait_until (libglib-2.0.so.0 + 0xb9ebc)
                #2  0x00007ee0c006d083 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28083)
                #3  0x00007ee0c00d1eea g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8ceea)
                #4  0x00007ee0c00d13ad g_thread_proxy (libglib-2.0.so.0 + 0x8c3ad)
                #5  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9968:
                #0  0x00007ee0bebfe62f __poll (libc.so.6 + 0xfc62f)
                #1  0x00007ee0c00a3f1f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5ef1f)
                #2  0x00007ee0c00a45bc g_main_context_iteration (libglib-2.0.so.0 + 0x5f5bc)
                #3  0x00007ee0bc69a8bd dconf_gdbus_worker_thread (libdconfsettings.so + 0xc8bd)
                #4  0x00007ee0c00d13ad g_thread_proxy (libglib-2.0.so.0 + 0x8c3ad)
                #5  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9969:
                #0  0x00007ee0bec0c206 epoll_wait (libc.so.6 + 0x10a206)
                #1  0x0000645e35658d90 n/a (slack + 0x5da3d90)
                #2  0x0000645e35658c27 n/a (slack + 0x5da3c27)
                #3  0x0000645e355fd2dd n/a (slack + 0x5d482dd)
                #4  0x0000645e355c279d n/a (slack + 0x5d0d79d)
                #5  0x0000645e35621708 n/a (slack + 0x5d6c708)
                #6  0x0000645e35621912 n/a (slack + 0x5d6c912)
                #7  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #8  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9971:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a70d n/a (slack + 0x5d6570d)
                #9  0x0000645e3561a61d n/a (slack + 0x5d6561d)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9959:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e31d01449 uv_cond_wait (slack + 0x244c449)
                #3  0x0000645e31cf1cc3 n/a (slack + 0x243ccc3)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9979:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a76d n/a (slack + 0x5d6576d)
                #9  0x0000645e3561a627 n/a (slack + 0x5d65627)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9967:
                #0  0x00007ee0bebfe62f __poll (libc.so.6 + 0xfc62f)
                #1  0x00007ee0c00a3f1f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5ef1f)
                #2  0x00007ee0c00a487f g_main_loop_run (libglib-2.0.so.0 + 0x5f87f)
                #3  0x00007ee0bff7d696 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x126696)
                #4  0x00007ee0c00d13ad g_thread_proxy (libglib-2.0.so.0 + 0x8c3ad)
                #5  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9935:
                #0  0x00007ee0bec0c206 epoll_wait (libc.so.6 + 0x10a206)
                #1  0x0000645e35658d90 n/a (slack + 0x5da3d90)
                #2  0x0000645e35658c27 n/a (slack + 0x5da3c27)
                #3  0x0000645e355fd2dd n/a (slack + 0x5d482dd)
                #4  0x0000645e355c279d n/a (slack + 0x5d0d79d)
                #5  0x0000645e35621708 n/a (slack + 0x5d6c708)
                #6  0x0000645e3560ab3d n/a (slack + 0x5d55b3d)
                #7  0x0000645e35621912 n/a (slack + 0x5d6c912)
                #8  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #9  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #10 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9972:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a70d n/a (slack + 0x5d6570d)
                #9  0x0000645e3561a61d n/a (slack + 0x5d6561d)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9983:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb97e80 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x95e80)
                #2  0x0000645e31d01276 uv_sem_wait (slack + 0x244c276)
                #3  0x0000645e31e92a13 n/a (slack + 0x25dda13)
                #4  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9976:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a70d n/a (slack + 0x5d6570d)
                #9  0x0000645e3561a61d n/a (slack + 0x5d6561d)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9975:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a70d n/a (slack + 0x5d6570d)
                #9  0x0000645e3561a61d n/a (slack + 0x5d6561d)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9981:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e35633ca5 n/a (slack + 0x5d7eca5)
                #3  0x0000645e368e686d n/a (slack + 0x703186d)
                #4  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #5  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9973:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a70d n/a (slack + 0x5d6570d)
                #9  0x0000645e3561a61d n/a (slack + 0x5d6561d)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9970:
                #0  0x00007ee0bebfec1c read (libc.so.6 + 0xfcc1c)
                #1  0x0000645e31eba4fb n/a (slack + 0x26054fb)
                #2  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #3  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #4  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 10060:
                #0  0x00007ee0bec0c206 epoll_wait (libc.so.6 + 0x10a206)
                #1  0x0000645e35658d90 n/a (slack + 0x5da3d90)
                #2  0x0000645e35658c27 n/a (slack + 0x5da3c27)
                #3  0x0000645e355fd2dd n/a (slack + 0x5d482dd)
                #4  0x0000645e355c279d n/a (slack + 0x5d0d79d)
                #5  0x0000645e35621708 n/a (slack + 0x5d6c708)
                #6  0x0000645e35621912 n/a (slack + 0x5d6c912)
                #7  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #8  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9974:
                #0  0x00007ee0bebfe62f __poll (libc.so.6 + 0xfc62f)
                #1  0x0000645e3563738e n/a (slack + 0x5d8238e)
                #2  0x0000645e35634505 n/a (slack + 0x5d7f505)
                #3  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #4  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9982:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x0000645e35633ca5 n/a (slack + 0x5d7eca5)
                #3  0x0000645e3565baff n/a (slack + 0x5da6aff)
                #4  0x0000645e355dc9bc n/a (slack + 0x5d279bc)
                #5  0x0000645e3559ba84 n/a (slack + 0x5ce6a84)
                #6  0x0000645e355fd2dd n/a (slack + 0x5d482dd)
                #7  0x0000645e355c279d n/a (slack + 0x5d0d79d)
                #8  0x0000645e35621708 n/a (slack + 0x5d6c708)
                #9  0x0000645e35621912 n/a (slack + 0x5d6c912)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9993:
                #0  0x00007ee0beb8cc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007ee0beb8f7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000645e35633dbd n/a (slack + 0x5d7edbd)
                #3  0x0000645e3565bb2d n/a (slack + 0x5da6b2d)
                #4  0x0000645e355dcae3 n/a (slack + 0x5d27ae3)
                #5  0x0000645e3561b49d n/a (slack + 0x5d6649d)
                #6  0x0000645e35619f6c n/a (slack + 0x5d64f6c)
                #7  0x0000645e3561aa7e n/a (slack + 0x5d65a7e)
                #8  0x0000645e3561a73d n/a (slack + 0x5d6573d)
                #9  0x0000645e3561a631 n/a (slack + 0x5d65631)
                #10 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #11 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #12 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9985:
                #0  0x00007ee0bec09d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007ee0c00fed10 g_cond_wait (libglib-2.0.so.0 + 0xb9d10)
                #2  0x00007ee0c006d0ab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x280ab)
                #3  0x00007ee0c006d537 g_async_queue_pop (libglib-2.0.so.0 + 0x28537)
                #4  0x00007ee0be3c6203 fc_thread_func (libpangoft2-1.0.so.0 + 0xd203)
                #5  0x00007ee0c00d13ad g_thread_proxy (libglib-2.0.so.0 + 0x8c3ad)
                #6  0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #7  0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9936:
                #0  0x00007ee0bebe3717 __libc_pread (libc.so.6 + 0xe1717)
                #1  0x0000645e35631c8b n/a (slack + 0x5d7cc8b)
                #2  0x0000645e35a22af2 n/a (slack + 0x616daf2)
                #3  0x0000645e35a0e32c n/a (slack + 0x615932c)
                #4  0x0000645e35603891 n/a (slack + 0x5d4e891)
                #5  0x0000645e355dfd4f n/a (slack + 0x5d2ad4f)
                #6  0x0000645e3560696b n/a (slack + 0x5d5196b)
                #7  0x0000645e35606910 n/a (slack + 0x5d51910)
                #8  0x0000645e35606515 n/a (slack + 0x5d51515)
                #9  0x0000645e35605fce n/a (slack + 0x5d50fce)
                #10 0x0000645e3561a985 n/a (slack + 0x5d65985)
                #11 0x0000645e3561a70d n/a (slack + 0x5d6570d)
                #12 0x0000645e3561a61d n/a (slack + 0x5d6561d)
                #13 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #14 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #15 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                
                Stack trace of thread 9937:
                #0  0x00007ee0bebe3717 __libc_pread (libc.so.6 + 0xe1717)
                #1  0x0000645e35631c8b n/a (slack + 0x5d7cc8b)
                #2  0x0000645e35a22af2 n/a (slack + 0x616daf2)
                #3  0x0000645e35a0e32c n/a (slack + 0x615932c)
                #4  0x0000645e35603891 n/a (slack + 0x5d4e891)
                #5  0x0000645e355dfd4f n/a (slack + 0x5d2ad4f)
                #6  0x0000645e3560696b n/a (slack + 0x5d5196b)
                #7  0x0000645e35606910 n/a (slack + 0x5d51910)
                #8  0x0000645e35606515 n/a (slack + 0x5d51515)
                #9  0x0000645e35605fce n/a (slack + 0x5d50fce)
                #10 0x0000645e3561a985 n/a (slack + 0x5d65985)
                #11 0x0000645e3561a70d n/a (slack + 0x5d6570d)
                #12 0x0000645e3561a61d n/a (slack + 0x5d6561d)
                #13 0x0000645e35634505 n/a (slack + 0x5d7f505)
                #14 0x00007ee0beb90272 start_thread (libc.so.6 + 0x8e272)
                #15 0x00007ee0bec0bdec __clone3 (libc.so.6 + 0x109dec)
                ELF object binary architecture: AMD x86-64

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Login to Sway
2. Launch Slack

### Expected behavior

It should not crash

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240519.6c0b7a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/r8nhgnkxacbnf4kv8kdi8b6ks3k9b16i-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313206
