From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cnijfilter_2_80 : filter crash
Date: Fri, 22 Dec 2023 20:09:11 +0000
Message-ID: <276125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276125
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Have a canon pixma mp210
2. Have nixos-23.11 installed (with gnome)
3. Install cnijfilter_2_80
4. Try to print

The print filter crash

### Notify maintainers
@jerith666

```console
[user@system:~]$ journalctl -r
systemd-coredump[4715]: [🡕] Process 4708 (pstocanonij) of user 36 dumped core.
                                                 
                                                 Module libcap.so.2 without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libsystemd.so.0 without build-id.
                                                 Module libgmp.so.10 without build-id.
                                                 Module libhogweed.so.6 without build-id.
                                                 Module libnettle.so.8 without build-id.
                                                 Module libtasn1.so.6 without build-id.
                                                 Module libunistring.so.5 without build-id.
                                                 Module libidn2.so.0 without build-id.
                                                 Module libp11-kit.so.0 without build-id.
                                                 Module libdbus-1.so.3 without build-id.
                                                 Module libssp.so.0 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libgnutls.so.30 without build-id.
                                                 Module libavahi-client.so.3 without build-id.
                                                 Module libavahi-common.so.3 without build-id.
                                                 Module libcups.so.2 without build-id.
                                                 Module libpopt.so.0 without build-id.
                                                 Module pstocanonij without build-id.
                                                 Stack trace of thread 4708:
                                                 #0  0x00000000f7ef65b9 __kernel_vsyscall (linux-gate.so.1 + 0x5b9)
                                                 #1  0x00000000f7c8ce17 __pthread_kill_implementation (libc.so.6 + 0x8ce17)
                                                 #2  0x00000000f7c3a5c5 raise (libc.so.6 + 0x3a5c5)
                                                 #3  0x00000000f7c222d2 abort (libc.so.6 + 0x222d2)
                                                 #4  0x00000000f7c23355 __libc_message.cold (libc.so.6 + 0x23355)
                                                 #5  0x00000000f7d376f1 __fortify_fail (libc.so.6 + 0x1376f1)
                                                 #6  0x00000000f7d370dd __chk_fail (libc.so.6 + 0x1370dd)
                                                 #7  0x000000000804a3ef make_filter_param_list (pstocanonij + 0x23ef)
                                                 #8  0x000000000804a5ec make_filter_param_line (pstocanonij + 0x25ec)
                                                 #9  0x000000000804b1cf make_cmd_param.constprop.0 (pstocanonij + 0x31cf)
                                                 #10 0x0000000008049443 main (pstocanonij + 0x1443)
                                                 #11 0x00000000f7c23be9 __libc_start_call_main (libc.so.6 + 0x23be9)
                                                 #12 0x00000000f7c23cac __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23cac)
                                                 #13 0x000000000804982c _start (pstocanonij + 0x182c)
                                                 ELF object binary architecture: Intel 80386
```
I do not know how I can debug this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276125
