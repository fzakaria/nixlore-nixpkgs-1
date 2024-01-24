From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Wed, 24 Jan 2024 11:30:26 +0000
Message-ID: <267540.c1907944502@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1907944502
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using @shadyalfred's config (maybe we both have a T420?) I get the mentioned log entries and a coredump:

```
systemd-coredump[2143]: [🡕] Process 2120 (Xorg) of user 0 dumped core.
                                             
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
                                             Module libunwind.so.8 without build-id.
                                             Module libudev.so.1 without build-id.
                                             Module libdbus-1.so.3 without build-id.
                                             Module Xorg without build-id.
                                             Stack trace of thread 2120:
                                             #0  0x00007f5a3655de6c __printf_fp_l_buffer (libc.so.6 + 0x57e6c)
                                             #1  0x00007f5a3656494d __printf_buffer (libc.so.6 + 0x5e94d)
                                             #2  0x00007f5a365656c1 __vfprintf_internal (libc.so.6 + 0x5f6c1)
                                             #3  0x00007f5a366218a3 __fprintf_chk (libc.so.6 + 0x11b8a3)
                                             #4  0x00000000005bfb85 LogSWrite (Xorg + 0x1bfb85)
                                             #5  0x00000000005bf349 LogVMessageVerbSigSafe (Xorg + 0x1bf349)
                                             #6  0x00000000005be779 ErrorFSigSafe (Xorg + 0x1be779)
                                             #7  0x00000000005b26b6 xorg_backtrace (Xorg + 0x1b26b6)
                                             #8  0x00000000005b6529 OsSigHandler (Xorg + 0x1b6529)
                                             #9  0x00007f5a36543a70 __restore_rt (libc.so.6 + 0x3da70)
                                             #10 0x00007f5a3655de6c __printf_fp_l_buffer (libc.so.6 + 0x57e6c)
                                             #11 0x00007f5a3656494d __printf_buffer (libc.so.6 + 0x5e94d)
                                             #12 0x00007f5a365656c1 __vfprintf_internal (libc.so.6 + 0x5f6c1)
                                             #13 0x00007f5a366218a3 __fprintf_chk (libc.so.6 + 0x11b8a3)
                                             #14 0x00000000005bfb85 LogSWrite (Xorg + 0x1bfb85)
                                             #15 0x00000000005bff74 LogVMessageVerb (Xorg + 0x1bff74)
                                             #16 0x00000000005c04af LogMessageVerb (Xorg + 0x1c04af)
                                             #17 0x00000000004b7188 InitExtensions (Xorg + 0xb7188)
                                             #18 0x00000000004496dc dix_main (Xorg + 0x496dc)
                                             #19 0x00007f5a3652dfce __libc_start_call_main (libc.so.6 + 0x27fce)
                                             #20 0x00007f5a3652e089 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28089)
                                             #21 0x0000000000432835 _start (Xorg + 0x32835)
                                             ELF object binary architecture: AMD x86-64
```
I think this should be investigated
