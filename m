From: "dmyTRUEk" <dmyTRUEk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM crashes to tty after quick login
Date: Sun, 03 Mar 2024 09:27:50 +0000
Message-ID: <292980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292980
X-GitHub-Login: dmyTRUEk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you login quick (in less than about 3 seconds) then SDDM opens my WM (Sway) but after about 0.5-1 seconds crashes to tty login.
If you login slow (wait more than about 3 seconds before logging in) then everything is ok.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable SDDM in configuration.nix, either with or without `wayland.enable = true`:
```nix
# configuraion.nix
services.xserver = {
    enable = true;
    xkb = {
        layout = "us";
    };
    displayManager.sddm = {
        enable = true;
        wayland.enable = true;
    };
};
```
2. `sudo nixos-rebuild boot`.
3. Reboot.
4. (In SDDM) quickly login (in less than about 3 seconds).
5. Observe WM/DE opening for less than a second and then crash to tty login.

### Expected behavior
Login without a crash to tty login.

### Screenshots
not sure how to make a screenshot of tty login :)

### Additional context
NixOS pkgs channel: unstable, updated yesterday.

Probably related part of logs:
```
Mar 02 12:39:49 acer-nixos systemd-coredump[1430]: Process 1275 (Xwayland) of user 1000 dumped core.
                                                   
                                                   Module libpciaccess.so.0 without build-id.
                                                   Module libdrm_intel.so.1 without build-id.
                                                   Module libdrm_nouveau.so.2 without build-id.
                                                   Module libdrm_amdgpu.so.1 without build-id.
                                                   Module libelf.so.0 without build-id.
                                                   Module libdrm_radeon.so.1 without build-id.
                                                   Module libsensors.so.5 without build-id.
                                                   Module libxml2.so.2 without build-id.
                                                   Module libncursesw.so.6 without build-id.
                                                   Module libstdc++.so.6 without build-id.
                                                   Module libxcb-sync.so.1 without build-id.
                                                   Module libxcb-present.so.0 without build-id.
                                                   Module libxcb-dri3.so.0 without build-id.
                                                   Module libxcb-xfixes.so.0 without build-id.
                                                   Module libxcb-dri2.so.0 without build-id.
                                                   Module libX11-xcb.so.1 without build-id.
                                                   Module libEGL.so.1 without build-id.
                                                   Module libgpg-error.so.0 without build-id.
                                                   Module libkeyutils.so.1 without build-id.
                                                   Module libkrb5support.so.0 without build-id.
                                                   Module libxcb.so.1 without build-id.
                                                   Module libzstd.so.1 without build-id.
                                                   Module liblz4.so.1 without build-id.
                                                   Module libgcrypt.so.20 without build-id.
                                                   Module libcap.so.2 without build-id.
                                                   Module libbrotlicommon.so.1 without build-id.
                                                   Module libGLdispatch.so.0 without build-id.
                                                   Module libXext.so.6 without build-id.
                                                   Module libX11.so.6 without build-id.
                                                   Module libGLX.so.0 without build-id.
                                                   Module libcom_err.so.3 without build-id.
                                                   Module libk5crypto.so.3 without build-id.
                                                   Module libkrb5.so.3 without build-id.
                                                   Module libgssapi_krb5.so.2 without build-id.
                                                   Module libxcb-randr.so.0 without build-id.
                                                   Module libexpat.so.1 without build-id.
                                                   Module libsystemd.so.0 without build-id.
                                                   Module libffi.so.8 without build-id.
                                                   Module liblzma.so.5 without build-id.
                                                   Module libgcc_s.so.1 without build-id.
                                                   Module libbrotlidec.so.1 without build-id.
                                                   Module libpng16.so.16 without build-id.
                                                   Module libbz2.so.1 without build-id.
                                                   Module libz.so.1 without build-id.
                                                   Module libfreetype.so.6 without build-id.
                                                   Module libfontenc.so.1 without build-id.
                                                   Module libGL.so.1 without build-id.
                                                   Module libXau.so.6 without build-id.
                                                   Module libtirpc.so.3 without build-id.
                                                   Module libxshmfence.so.1 without build-id.
                                                   Module liboeffis.so.1 without build-id.
                                                   Module libei.so.1 without build-id.
                                                   Module libepoxy.so.0 without build-id.
                                                   Module libdrm.so.2 without build-id.
                                                   Module libxcvt.so.0 without build-id.
                                                   Module libunwind.so.8 without build-id.
                                                   Module libXdmcp.so.6 without build-id.
                                                   Module libXfont2.so.2 without build-id.
                                                   Module Xwayland without build-id.
                                                   Stack trace of thread 1275:
                                                   #0  0x00007fd6277e507c __pthread_kill_implementation (libc.so.6 + 0x8d07c)
                                                   #1  0x00007fd627795e06 raise (libc.so.6 + 0x3de06)
                                                   #2  0x00007fd62777e8f5 abort (libc.so.6 + 0x268f5)
                                                   #3  0x000000000057133a OsAbort (Xwayland + 0x17133a)
                                                   #4  0x0000000000576853 AbortServer (Xwayland + 0x176853)
                                                   #5  0x0000000000577755 FatalError (Xwayland + 0x177755)
                                                   #6  0x000000000041e01e InitOutput (Xwayland + 0x1e01e)
                                                   #7  0x000000000049c600 dix_main (Xwayland + 0x9c600)
                                                   #8  0x00007fd6277800ce __libc_start_call_main (libc.so.6 + 0x280ce)
                                                   #9  0x00007fd627780189 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28189)
                                                   #10 0x000000000041d4d5 _start (Xwayland + 0x1d4d5)
                                                   
                                                   Stack trace of thread 1306:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1305:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1307:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1309:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1310:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1308:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1312:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1313:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   
                                                   Stack trace of thread 1311:
                                                   #0  0x00007fd6277dfebe __futex_abstimed_wait_common (libc.so.6 + 0x87ebe)
                                                   #1  0x00007fd6277e2720 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a720)
                                                   #2  0x00007fd601f17b09 cnd_wait (radeonsi_dri.so + 0x117b09)
                                                   #3  0x00007fd601ef7ecb util_queue_thread_func (radeonsi_dri.so + 0xf7ecb)
                                                   #4  0x00007fd601f17a47 impl_thrd_routine (radeonsi_dri.so + 0x117a47)
                                                   #5  0x00007fd6277e3383 start_thread (libc.so.6 + 0x8b383)
                                                   #6  0x00007fd62786600c __clone3 (libc.so.6 + 0x10e00c)
                                                   ELF object binary architecture: AMD x86-64
```
Full log (fresh boot, fast login, crash, tty, login in tty, launch sway through tty by exec sway, save (i guess all) journalctl logs to file) [here](https://pastebin.com/1FWVJwzv).

### Notify maintainers
@abbradar @ttuegel @k900

### Metadata
`nix-shell -p nix-info --run "nix-info -m"` result:

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292980
