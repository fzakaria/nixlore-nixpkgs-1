From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?playerctl:_playerctld_segmentation_fault_core_dumped_?= =?utf-8?q?=F0=9F=92=80?=
Date: Wed, 31 Jul 2024 13:07:33 +0000
Message-ID: <331286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331286
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
playerctld binary in this package throws segmentation fault:
```console
Jul 31 11:39:03 work systemd[3851]: Starting MPRIS media player daemon...
Jul 31 11:39:03 work systemd[3851]: Started MPRIS media player daemon.
Jul 31 11:39:04 work playerctld[3878]: could not get properties for active player: GDBus.Error:org.freedesktop.DBus.Properties.Error.InterfaceNotFound: Error return with empty body: 
Jul 31 11:39:04 work playerctld[3878]: could not get properties for active player: GDBus.Error:org.freedesktop.DBus.Properties.Error.InterfaceNotFound: Error return with empty body: 
Jul 31 11:39:15 work systemd-coredump[4501]: [🡕] Process 3878 (playerctld) of user 1000 dumped core.
                                             
                                             Module libselinux.so.1 without build-id.
                                             Module libz.so.1 without build-id.
                                             Module libpcre2-8.so.0 without build-id.
                                             Module libffi.so.8 without build-id.
                                             Module playerctld without build-id.
                                             Stack trace of thread 3878:
                                             #0  0x00007f722cd55680 g_bit_lock (libglib-2.0.so.0 + 0x2a680)
                                             #1  0x00007f722cdda157 g_variant_n_children (libglib-2.0.so.0 + 0xaf157)
                                             #2  0x00000000004055ac proxy_method_call_async_callback (playerctld + 0x55ac)
                                             #3  0x00007f722cbeefc3 g_task_return_now (libgio-2.0.so.0 + 0xc0fc3)
                                             #4  0x00007f722cbeeff9 complete_in_idle_cb (libgio-2.0.so.0 + 0xc0ff9)
                                             #5  0x00007f722cd88f89 g_main_dispatch (libglib-2.0.so.0 + 0x5df89)
                                             #6  0x00007f722cd8c2c7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x612c7)
                                             #7  0x00007f722cd8cbcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                             #8  0x0000000000403d99 main (playerctld + 0x3d99)
                                             #9  0x00007f722c96114e __libc_start_call_main (libc.so.6 + 0x2a14e)
                                             #10 0x00007f722c961209 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a209)
                                             #11 0x00000000004040d5 _start (playerctld + 0x40d5)
                                             
                                             Stack trace of thread 3886:
                                             #0  0x00007f722ca38d1f __poll (libc.so.6 + 0x101d1f)
                                             #1  0x00007f722cd8c21f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                             #2  0x00007f722cd8c8ec g_main_context_iteration (libglib-2.0.so.0 + 0x618ec)
                                             #3  0x00007f722cd8c941 glib_worker_main (libglib-2.0.so.0 + 0x61941)
                                             #4  0x00007f722cdbb0ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                             #5  0x00007f722c9c7a42 start_thread (libc.so.6 + 0x90a42)
                                             #6  0x00007f722ca4705c __clone3 (libc.so.6 + 0x11005c)
                                             
                                             Stack trace of thread 3902:
                                             #0  0x00007f722ca38d1f __poll (libc.so.6 + 0x101d1f)
                                             #1  0x00007f722cd8c21f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                             #2  0x00007f722cd8cbcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                             #3  0x00007f722cc608e6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1328e6)
                                             #4  0x00007f722cdbb0ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                             #5  0x00007f722c9c7a42 start_thread (libc.so.6 + 0x90a42)
                                             #6  0x00007f722ca4705c __clone3 (libc.so.6 + 0x11005c)
                                             
                                             Stack trace of thread 3885:
                                             #0  0x00007f722ca44ded syscall (libc.so.6 + 0x10dded)
                                             #1  0x00007f722cdea450 g_cond_wait (libglib-2.0.so.0 + 0xbf450)
                                             #2  0x00007f722cd5365b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2865b)
                                             #3  0x00007f722cdbb8a2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x908a2)
                                             #4  0x00007f722cdbb0ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                             #5  0x00007f722c9c7a42 start_thread (libc.so.6 + 0x90a42)
                                             #6  0x00007f722ca4705c __clone3 (libc.so.6 + 0x11005c)
                                             ELF object binary architecture: AMD x86-64
Jul 31 11:39:15 work systemd[3851]: playerctld.service: Main process exited, code=dumped, status=11/SEGV
Jul 31 11:39:15 work systemd[3851]: playerctld.service: Failed with result 'core-dump'.
```
### Steps To Reproduce
Steps to reproduce the behavior:
run the binary as a systemd service (you can use home manager) or just on the command line

### Expected behavior
Service works as expected

### Additional context
home manager:
```nix
services.playerctld.enable
```
### Notify maintainers
@puffnfresh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331286
