From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running flatpak applications on NixOS crashes with segmentation fault
Date: Mon, 16 Dec 2024 23:12:17 +0000
Message-ID: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

One of my NixOS machines with flatpak enabled seems to be a in bad state that doesn't allow any flatpak applications to run. Flatpak itself is still able to do things like `list` or `repair`, but running any application results in a `Segmentation fault (core dumped)`

Has anyone encountered this issue before and what is the correct way get a backtrace from a crashing program from NixOS?

I'm trying to follow up on another bug report I reported at Flatpak here:
https://github.com/flatpak/flatpak/issues/6039

Thanks

## Steps To Reproduce

Steps to reproduce the behavior:

1. Running any flatpak application from the desktop UI (KDE) results in the icon appearing in the taskbar for a few seconds before disappearing. Some applications will trigger a KDE notification (Portal) that X application is running in the background.

1. Attempting to run the application from the terminal results in the Segmentation fault (core dumped) message. For example:
```
flatpak run com.github.tchx84.Flatseal
Segmentation fault (core dumped)

flatpak run com.valvesoftware.Steam
Segmentation fault (core dumped)
```
I was able to use flatpak-coredumpctl to help troubleshoot. At first I was getting the following output:
```
flatpak-coredumpctl io.freetubeapp.FreeTube
Executable /nix/store/kfmql08inbrz0b6lmz5nbjpkfgzaprjk-OpenTabletDriver-0.6.4.0-unstable-2024-11-25/lib/OpenTabletDriver/OpenTabletDriver.Daemon doesn't seem to be a flatpaked application.
Running: `"flatpak" "run" "--filesystem=home" "--filesystem=/tmp" "--command=gdb" "--devel" "io.freetubeapp.FreeTube" "/nix/store/kfmql08inbrz0b6lmz5nbjpkfgzaprjk-OpenTabletDriver-0.6.4.0-unstable-2024-11-25/lib/OpenTabletDriver/OpenTabletDriver.Daemon" "/tmp/tmpetbyuxju"`
error: runtime/org.freedesktop.Sdk/x86_64/23.08 not installed
Traceback (most recent call last):
  File "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-coredumpctl-wrapped", line 83, in <module>
    coredumper.run()
  File "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-coredumpctl-wrapped", line 58, in run
    subprocess.check_call(flatpak_command)
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['flatpak', 'run', '--filesystem=home', '--filesystem=/tmp', '--command=gdb', '--devel', 'io.freetubeapp.FreeTube', '/nix/store/kfmql08inbrz0b6lmz5nbjpkfgzaprjk-OpenTabletDriver-0.6.4.0-unstable-2024-11-25/lib/OpenTabletDriver/OpenTabletDriver.Daemon', '/tmp/tmpetbyuxju']' returned non-zero exit status 1
```
After some searching, I was able to figure out that I was missing `org.freedesktop.Sdk` from the error line. I was able to install the missing sdk with `flatpak install flathub org.freedesktop.Sdk`.

However, now I'm getting the following core dump message:
```
flatpak-coredumpctl io.freetubeapp.FreeTube
Executable /nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped doesn't seem to be a flatpaked application.
Running: `"flatpak" "run" "--filesystem=home" "--filesystem=/tmp" "--command=gdb" "--devel" "io.freetubeapp.FreeTube" "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" "/tmp/tmpaeiywcak"`
Traceback (most recent call last):
  File "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-coredumpctl-wrapped", line 83, in <module>
    coredumper.run()
  File "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-coredumpctl-wrapped", line 58, in run
    subprocess.check_call(flatpak_command)
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['flatpak', 'run', '--filesystem=home', '--filesystem=/tmp', '--command=gdb', '--devel', 'io.freetubeapp.FreeTube', '/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped', '/tmp/tmpaeiywcak']' died with <Signals.SIGSEGV: 11>.
```
I was not able to figure out how to use the `gdb` terminal with flatpaks, but I was able to use `coredumpctl info -1`  and `coredumpctl gdb -1`.
```
coredumpctl info -1
           PID: 42654 (.flatpak-wrappe)
           UID: 1000 (shyuen)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2024-12-16 16:01:54 MST (34s ago)
  Command Line: flatpak run io.freetubeapp.FreeTube
    Executable: /nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-flatpak-io.freetubeapp.FreeTube-42654.scope
          Unit: user@1000.service
     User Unit: app-flatpak-io.freetubeapp.FreeTube-42654.scope
         Slice: user-1000.slice
     Owner UID: 1000 (shyuen)
       Boot ID: b1371cffe65943da8c19c98a91794d4d
    Machine ID: 13d61eabc91b48dfba27ff80c8d949d6
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2eflatpak-wrappe.1000.b1371cffe65943da8c19c98a91794d4d.42654.1734390114000000.zst (present)
  Size on Disk: 555.3K
       Message: Process 42654 (.flatpak-wrappe) of user 1000 dumped core.
                
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libunistring.so.5 without build-id.
                Module libattr.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libcap.so.2 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libselinux.so.1 without build-id.
                Module libgpg-error.so.0 without build-id.
                Module libassuan.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libacl.so.1 without build-id.
                Module libyaml-0.so.2 without build-id.
                Module libxmlb.so.2 without build-id.
                Module libxml2.so.2 without build-id.
                Module libXau.so.6 without build-id.
                Module libpolkit-gobject-1.so.0 without build-id.
                Module libpolkit-agent-1.so.0 without build-id.
                Module libostree-1.so.1 without build-id.
                Module libseccomp.so.2 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgpgme.so.11 without build-id.
                Module libdconf.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libarchive.so.13 without build-id.
                Module libappstream.so.5 without build-id.
                Stack trace of thread 42654:
                #0  0x00000000004b86a3 get_nix_closure (.flatpak-wrapped + 0xb86a3)
                #1  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #2  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #3  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #4  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #5  0x00000000004b872d add_nix_store_symlink_targets (.flatpak-wrapped + 0xb872d)
                #6  0x00000000004c317f flatpak_run_app (.flatpak-wrapped + 0xc317f)
                #7  0x000000000042d39e flatpak_builtin_run (.flatpak-wrapped + 0x2d39e)
                #8  0x000000000041b72a main (.flatpak-wrapped + 0x1b72a)
                #9  0x00007fed99cdc27e __libc_start_call_main (libc.so.6 + 0x2a27e)
                #10 0x00007fed99cdc339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
                #11 0x000000000041c545 _start (.flatpak-wrapped + 0x1c545)
                
                Stack trace of thread 42655:
                #0  0x00007fed99dc013d syscall (libc.so.6 + 0x10e13d)
                #1  0x00007fed99f3d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
                #2  0x00007fed99ed470b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2970b)
                #3  0x00007fed99f3e1b2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x931b2)
                #4  0x00007fed99f3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                #5  0x00007fed99d42d02 start_thread (libc.so.6 + 0x90d02)
                #6  0x00007fed99dc23ac __clone3 (libc.so.6 + 0x1103ac)
                
                Stack trace of thread 42656:
                #0  0x00007fed99db46b6 ppoll (libc.so.6 + 0x1026b6)
                #1  0x00007fed99f0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                #2  0x00007fed99f0de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
                #3  0x00007fed99f0def1 glib_worker_main (libglib-2.0.so.0 + 0x62ef1)
                #4  0x00007fed99f3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                #5  0x00007fed99d42d02 start_thread (libc.so.6 + 0x90d02)
                #6  0x00007fed99dc23ac __clone3 (libc.so.6 + 0x1103ac)
                
                Stack trace of thread 42657:
                #0  0x00007fed99db46b6 ppoll (libc.so.6 + 0x1026b6)
                #1  0x00007fed99f0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                #2  0x00007fed99f0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                #3  0x00007fed9a1331a6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1331a6)
                #4  0x00007fed99f3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                #5  0x00007fed99d42d02 start_thread (libc.so.6 + 0x90d02)
                #6  0x00007fed99dc23ac __clone3 (libc.so.6 + 0x1103ac)
                ELF object binary architecture: AMD x86-64
```
```
coredumpctl gdb -1
           PID: 42654 (.flatpak-wrappe)
           UID: 1000 (shyuen)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2024-12-16 16:01:54 MST (1min 15s ago)
  Command Line: flatpak run io.freetubeapp.FreeTube
    Executable: /nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-flatpak-io.freetubeapp.FreeTube-42654.scope
          Unit: user@1000.service
     User Unit: app-flatpak-io.freetubeapp.FreeTube-42654.scope
         Slice: user-1000.slice
     Owner UID: 1000 (shyuen)
       Boot ID: b1371cffe65943da8c19c98a91794d4d
    Machine ID: 13d61eabc91b48dfba27ff80c8d949d6
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2eflatpak-wrappe.1000.b1371cffe65943da8c19c98a91794d4d.42654.1734390114000000.zst (present)
  Size on Disk: 555.3K
       Message: Process 42654 (.flatpak-wrappe) of user 1000 dumped core.
                
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libunistring.so.5 without build-id.
                Module libattr.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libcap.so.2 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libselinux.so.1 without build-id.
                Module libgpg-error.so.0 without build-id.
                Module libassuan.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libacl.so.1 without build-id.
                Module libyaml-0.so.2 without build-id.
                Module libxmlb.so.2 without build-id.
                Module libxml2.so.2 without build-id.
                Module libXau.so.6 without build-id.
                Module libpolkit-gobject-1.so.0 without build-id.
                Module libpolkit-agent-1.so.0 without build-id.
                Module libostree-1.so.1 without build-id.
                Module libseccomp.so.2 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgpgme.so.11 without build-id.
                Module libdconf.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libarchive.so.13 without build-id.
                Module libappstream.so.5 without build-id.
                Stack trace of thread 42654:
                #0  0x00000000004b86a3 get_nix_closure (.flatpak-wrapped + 0xb86a3)
                #1  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #2  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #3  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #4  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                #5  0x00000000004b872d add_nix_store_symlink_targets (.flatpak-wrapped + 0xb872d)
                #6  0x00000000004c317f flatpak_run_app (.flatpak-wrapped + 0xc317f)
                #7  0x000000000042d39e flatpak_builtin_run (.flatpak-wrapped + 0x2d39e)
                #8  0x000000000041b72a main (.flatpak-wrapped + 0x1b72a)
                #9  0x00007fed99cdc27e __libc_start_call_main (libc.so.6 + 0x2a27e)
                #10 0x00007fed99cdc339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
                #11 0x000000000041c545 _start (.flatpak-wrapped + 0x1c545)
                
                Stack trace of thread 42655:
                #0  0x00007fed99dc013d syscall (libc.so.6 + 0x10e13d)
                #1  0x00007fed99f3d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
                #2  0x00007fed99ed470b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2970b)
                #3  0x00007fed99f3e1b2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x931b2)
                #4  0x00007fed99f3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                #5  0x00007fed99d42d02 start_thread (libc.so.6 + 0x90d02)
                #6  0x00007fed99dc23ac __clone3 (libc.so.6 + 0x1103ac)
                
                Stack trace of thread 42656:
                #0  0x00007fed99db46b6 ppoll (libc.so.6 + 0x1026b6)
                #1  0x00007fed99f0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                #2  0x00007fed99f0de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
                #3  0x00007fed99f0def1 glib_worker_main (libglib-2.0.so.0 + 0x62ef1)
                #4  0x00007fed99f3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                #5  0x00007fed99d42d02 start_thread (libc.so.6 + 0x90d02)
                #6  0x00007fed99dc23ac __clone3 (libc.so.6 + 0x1103ac)
                
                Stack trace of thread 42657:
                #0  0x00007fed99db46b6 ppoll (libc.so.6 + 0x1026b6)
                #1  0x00007fed99f0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                #2  0x00007fed99f0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                #3  0x00007fed9a1331a6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1331a6)
                #4  0x00007fed99f3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                #5  0x00007fed99d42d02 start_thread (libc.so.6 + 0x90d02)
                #6  0x00007fed99dc23ac __clone3 (libc.so.6 + 0x1103ac)
                ELF object binary architecture: AMD x86-64
```
## Expected behavior

Applications should start up and run.

## Additional context

I think this is more of a troubleshooting issue more than a bug. I believe Flatpak got into a bad state on this particular machine. Another computer that also uses NixOS flatpaks doesn't encounter this issue.

I have tried the following to no avail:
1. Do a `flatpak repair`
2. `mv` or delete the `~/.local/share/flatpak`
3.  Uninstall flatpak by removing `services.flatpak.enable = true` and rebuilding, doing a `sudo nix-collect-garbage -d` to clean it out, and doing another `nixos-rebuild` to add flatpak back in.

Note: I'm using flakes to setup my NixOS and have been running on unstable branch for the last 3 months. This issue with my flatpak install happened a while back (about 2 months ago),  but it wasn't do to the switch to unstable branch.  I didn't do much about this problem, since I was able use the nix packaged versions of some applications.

## Metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 25.05 (Warbler), 25.05.20241211.5d67ea6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(shyuen): `"nixos"`
 - channels(root): `"home-manager, nixos-24.05, nixpkgs"`
 - nixpkgs: `/nix/store/rhn4fkh7hqjlqs9j6naaq623qpl62yz0-source`
```
## Notify maintainers

[Seth](https://github.com/getchoo) <[getchoo@tuta.io](mailto:getchoo@tuta.io)>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365726
