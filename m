From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Wed, 24 Jan 2024 16:50:59 +0000
Message-ID: <267540.c1908535755@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1908535755
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah. I’ve just noticed that when I show the logs for everything not just `bumblebeed`

logs
```
systemd-coredump[2748]: [🡕] Process 2743 (Xorg) of user 0 dumped core.
                                              
                                              Module libwfb.so without build-id.
                                              Module mouse_drv.so without build-id.
                                              Module nvidia_drv.so without build-id.
                                              Module libnvidia-glcore.so.390.157 without build-id.
                                              Module libnvidia-tls.so.390.157 without build-id.
                                              Module libglx.so without build-id.
                                              Module libbrotlicommon.so.1 without build-id.
                                              Module libbrotlidec.so.1 without build-id.
                                              Module libpng16.so.16 without build-id.
                                              Module libbz2.so.1 without build-id.
                                              Module libz.so.1 without build-id.
                                              Module libfreetype.so.6 without build-id.
                                              Module libfontenc.so.1 without build-id.
                                              Module liblzma.so.5 without build-id.
                                              Module libgcc_s.so.1 without build-id.
                                              Module libcap.so.2 without build-id.
                                              Module libXdmcp.so.6 without build-id.
                                              Module libxshmfence.so.1 without build-id.
                                              Module libsystemd.so.0 without build-id.
                                              Module libXau.so.6 without build-id.
                                              Module libXfont2.so.2 without build-id.
                                              Module libdrm.so.2 without build-id.
                                              Module libpciaccess.so.0 without build-id.
                                              Module libxcvt.so.0 without build-id.
                                              Module libxcvt.so.0 without build-id.
                                              Module libunwind.so.8 without build-id.
                                              Module libudev.so.1 without build-id.
                                              Module libdbus-1.so.3 without build-id.
                                              Module Xorg without build-id.
                                              Stack trace of thread 2743:
                                              #0  0x00007fe88f285e6c __printf_fp_l_buffer (libc.so.6 + 0x57e6c)
                                              #1  0x00007fe88f28c94d __printf_buffer (libc.so.6 + 0x5e94d)
                                              #2  0x00007fe88f28d6c1 __vfprintf_internal (libc.so.6 + 0x5f6c1)
                                              #3  0x00007fe88f3498a3 __fprintf_chk (libc.so.6 + 0x11b8a3)
                                              #4  0x00000000005bfb15 LogSWrite (Xorg + 0x1bfb15)
                                              #5  0x00000000005bf2d9 LogVMessageVerbSigSafe (Xorg + 0x1bf2d9)
                                              #6  0x00000000005be709 ErrorFSigSafe (Xorg + 0x1be709)
                                              #7  0x00000000005b2646 xorg_backtrace (Xorg + 0x1b2646)
                                              #8  0x00000000005b64b9 OsSigHandler (Xorg + 0x1b64b9)
                                              #9  0x00007fe88f26ba70 __restore_rt (libc.so.6 + 0x3da70)
                                              #10 0x00007fe88f285e6c __printf_fp_l_buffer (libc.so.6 + 0x57e6c)
                                              #11 0x00007fe88f28c94d __printf_buffer (libc.so.6 + 0x5e94d)
                                              #12 0x00007fe88f28d6c1 __vfprintf_internal (libc.so.6 + 0x5f6c1)
                                              #13 0x00007fe88f3498a3 __fprintf_chk (libc.so.6 + 0x11b8a3)
                                              #14 0x00000000005bfb15 LogSWrite (Xorg + 0x1bfb15)
                                              #15 0x00000000005bff04 LogVMessageVerb (Xorg + 0x1bff04)
                                              #16 0x00000000005c043f LogMessageVerb (Xorg + 0x1c043f)
                                              #17 0x00000000004b71d8 InitExtensions (Xorg + 0xb71d8)
                                              #18 0x000000000044957c dix_main (Xorg + 0x4957c)
                                              #19 0x00007fe88f255fce __libc_start_call_main (libc.so.6 + 0x27fce)
                                              #20 0x00007fe88f256089 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28089)
                                              #21 0x0000000000432835 _start (Xorg + 0x32835)
                                              ELF object binary architecture: AMD x86-64
systemd[1]: systemd-coredump@2-2747-0.service: Deactivated successfully.
bumblebeed[936]: [XORG] (EE)
bumblebeed[936]: [XORG] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
bumblebeed[936]: [XORG] (WW) NVIDIA(0): Unable to get display device for DPI computation.
bumblebeed[936]: [XORG] (WW) NVIDIA(0): Option "NoLogo" is not used
bumblebeed[936]: X did not start properly
```
It’s the same as @woffs’ but has this line duplicated for some reason:
`                                             Module libxcvt.so.0 without build-id.`

I wonder if this is relevant
https://discourse.nixos.org/t/nvidia-optimus-why-does-22-11-work-and-23-11-not/38386
