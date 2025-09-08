From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Auto-resizing / auto-adjusting the guest resolution to VMware window size does not work
Date: Mon, 08 Sep 2025 08:36:21 +0000
Message-ID: <396378.c3265192914@nixpkgs.nixlore.dev>
In-Reply-To: <396378@nixpkgs.nixlore.dev>
References: <396378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396378#issuecomment-3265192914
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michal-pikosz Since posting the bug report I have updated from NixOS 25.05 to 25.11.20250908.c83b8c4 and, unfortunately, your solution doesn't work for me on  – after adding the `vmware` driver Xserver no longer starts, see the logs below. :(

**EDIT:** Looks like that issue is already being tracked under https://github.com/NixOS/nixpkgs/issues/432883.

**Logs:**

```
$ journalctl
[…]
Sep 08 10:17:07 thehost systemd-coredump[1425]: [🡕] Process 1338 (X) of user 0 dumped core.

                                                Module /nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg without build-id.
                                                Module libshadowfb.so without build-id.
                                                Module libvgahw.so without build-id.
                                                Module vmware_drv.so without build-id.
                                                Module libxcb.so.1 without build-id.
                                                Module libGLdispatch.so.0 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libGLX.so.0 without build-id.
                                                Module libGL.so.1 without build-id.
                                                Module libglx.so without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libpng16.so.16 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libfreetype.so.6 without build-id.
                                                Module libfontenc.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libcap.so.2 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libxshmfence.so.1 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libXfont2.so.2 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libpciaccess.so.0 without build-id.
                                                Module libxcvt.so.0 without build-id.
                                                Module libunwind.so.8 without build-id.
                                                Stack trace of thread 1338:
                                                #0  0x00007fbf2349cf3c __pthread_kill_implementation (libc.so.6 + 0x9cf3c)
                                                #1  0x00007fbf2344190e raise (libc.so.6 + 0x4190e)
                                                #2  0x00007fbf23428942 abort (libc.so.6 + 0x28942)
                                                #3  0x00000000005d972a OsAbort (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1d972a)
                                                #4  0x00000000005df7f3 AbortServer (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1df7f3)
                                                #5  0x00000000005e08e3 FatalError (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1e08e3)
                                                #6  0x00000000005d67c1 OsSigHandler (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1d67c1)
                                                #7  0x00007fbf234419c0 __restore_rt (libc.so.6 + 0x419c0)
                                                #8  0x00007fbf2357fbd3 __memset_avx2_unaligned_erms (libc.so.6 + 0x17fbd3)
                                                #9  0x00007fbf22f705b9 VMWAREScreenInit (vmware_drv.so + 0x75b9)
                                                #10 0x0000000000447c5e AddScreen (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x47c5e)
                                                #11 0x000000000048facc InitOutput (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x8facc)
                                                #12 0x000000000044beb9 dix_main (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x4beb9)
                                                #13 0x00007fbf2342a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                #14 0x00007fbf2342a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                #15 0x00000000004334c5 _start (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x334c5)
                                                ELF object binary architecture: AMD x86-64
[…]
Sep 08 10:17:07 thehost systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
```
