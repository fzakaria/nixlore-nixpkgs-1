From: "bwolf" <bwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Wed, 25 Jun 2025 15:20:32 +0000
Message-ID: <419838.c3005181657@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3005181657
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I checked that the "fix" has been merged into nixos-25.05 and update my system to it. Too bad I still see errors like this:

```
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: Dumping IP State
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: Dumping IP State Completed
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring gfx_0.0.0 timeout, signaled seq=244, emitted seq=246
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: Process information: process chromium pid 5251 thread chromium:cs0 pid 5317
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: GPU reset begin!
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: MODE2 reset
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: GPU reset succeeded, trying to resume
Jun 25 10:42:35 kazuki kernel: [drm] PCIE GART of 1024M enabled (table at 0x000000F41FC00000).
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: PSP is resuming...
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: reserve 0xa00000 from 0xf41e000000 for PSP TMR
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: RAS: optional ras ta ucode is not available
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: RAP: optional rap ta ucode is not available
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: SMU is resuming...
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: SMU is resumed successfully!
Jun 25 10:42:35 kazuki kernel: [drm] kiq ring mec 2 pipe 1 q 0
Jun 25 10:42:35 kazuki kernel: [drm] DMUB hardware initialized: version=0x05002000
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring gfx_0.1.0 uses VM inv eng 1 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 4 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 5 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring kiq_0.2.1.0 uses VM inv eng 12 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring sdma0 uses VM inv eng 13 on hub 0
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 8
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 8
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 8
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 8
Jun 25 10:42:35 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: GPU reset(2) succeeded!
Jun 25 10:42:35 kazuki kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
Jun 25 10:42:35 kazuki kernel: chromium[5251]: segfault at 0 ip 000056457eca9e20 sp 00007ffda4166870 error 4 in chromium[3638e20,56457dfc3000+e311000] likely on CP>
Jun 25 10:42:35 kazuki kernel: Code: 05 48 8d 5d d0 48 89 df e8 5d f9 96 05 48 89 df e8 45 3b 96 05 cc 0f 0b cc cc 55 48 89 e5 41 57 41 56 53 48 83 ec 18 48 89 fb >
Jun 25 10:42:35 kazuki systemd-coredump[6326]: Process 5251 (chromium) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Jun 25 10:42:35 kazuki systemd[1]: Created slice Slice /system/systemd-coredump.
```

It is a AMD RX 6600 running on a AMD Ryzen 9 7950X system.

I have this errors periodically using browsers like Chromium and Edge. Like this:

```
Jun 25 17:01:47 kazuki systemd-coredump[47321]: [🡕] Process 45745 (msedge) of user 1000 dumped core.

                                                Module libva-drm.so.2 without build-id.
                                                Module libva.so.2 without build-id.
                                                Module libpciaccess.so.0 without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module libdrm_intel.so.1 without build-id.
                                                Module libdrm_amdgpu.so.1 without build-id.
                                                Module libsensors.so.5 without build-id.
                                                Module libGLdispatch.so.0 without build-id.
                                                Module libEGL.so.1 without build-id.
                                                Module libxcb-keysyms.so.1 without build-id.
                                                Module libxshmfence.so.1 without build-id.
                                                Module libxcb-randr.so.0 without build-id.
                                                Module libxcb-sync.so.1 without build-id.
                                                Module libxcb-xfixes.so.0 without build-id.
                                                Module libxcb-present.so.0 without build-id.
                                                Module libxcb-dri3.so.0 without build-id.
                                                Module libX11-xcb.so.1 without build-id.
                                                Module libzstd.so.1 without build-id.
                                                Module libxml2.so.2 without build-id.
                                                Module libstdc++.so.6 without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libgraphite2.so.3 without build-id.
                                                Module libdatrie.so.1 without build-id.
                                                Module libgmp.so.10 without build-id.
                                                Module libnettle.so.8 without build-id.
                                                Module libhogweed.so.6 without build-id.
                                                Module libtasn1.so.6 without build-id.
                                                Module libunistring.so.5 without build-id.
                                                Module libidn2.so.0 without build-id.
                                                Module libp11-kit.so.0 without build-id.
                                                Module libssp.so.0 without build-id.
                                                Module libcap.so.2 without build-id.
                                                Module libxcb-shm.so.0 without build-id.
                                                Module libxcb-render.so.0 without build-id.
                                                Module libfreetype.so.6 without build-id.
                                                Module libfontconfig.so.1 without build-id.
                                                Module libpng16.so.16 without build-id.
                                                Module libharfbuzz.so.0 without build-id.
                                                Module libthai.so.0 without build-id.
                                                Module libfribidi.so.0 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libXrender.so.1 without build-id.
                                                Module libXi.so.6 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libgnutls.so.30 without build-id.
                                                Module libavahi-client.so.3 without build-id.
                                                Module libavahi-common.so.3 without build-id.
                                                Module libselinux.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module libplc4.so without build-id.
                                                Module libplds4.so without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module libpcre2-8.so.0 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libasound.so.2 without build-id.
                                                Module libpango-1.0.so.0 without build-id.
                                                Module libgbm.so.1 without build-id.
                                                Module libXrandr.so.2 without build-id.
                                                Module libXfixes.so.3 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libXdamage.so.1 without build-id.
                                                Module libXcomposite.so.1 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libxkbcommon.so.0 without build-id.
...

                                                Stack trace of thread 45851:
                                                #0  0x00007f4cc6697249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                                                #1  0x00007f4cc6699f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                                                #2  0x00007f4cab3d3179 cnd_wait (libgallium-25.0.7.so + 0x5d3179)
                                                #3  0x00007f4cab39d12b util_queue_thread_func (libgallium-25.0.7.so + 0x59d12b)
                                                #4  0x00007f4cab3d30a7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30a7)
                                                #5  0x00007f4cc669af08 start_thread (libc.so.6 + 0x9af08)
                                                #6  0x00007f4cc67230ac __clone3 (libc.so.6 + 0x1230ac)

                                                Stack trace of thread 47257:
                                                #0  0x00007f4cc6697249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                                                #1  0x00007f4cc6699f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                                                #2  0x0000562ea4bcc1b3 n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xafb11b3)
                                                #3  0x0000562ea4c0185e n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xafe685e)
                                                #4  0x0000562ea4b67664 n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xaf4c664)
                                                #5  0x0000562ea4bad0b5 n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xaf920b5)
                                                #6  0x0000562ea4badb5b n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xaf92b5b)
                                                #7  0x0000562ea4bad94d n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xaf9294d)
                                                #8  0x0000562ea4bad81d n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xaf9281d)
                                                #9  0x0000562ea4bccc0d n/a (/nix/store/b52v9244iczlzrnmdlgdjxb4hp848a36-microsoft-edge-137.0.3296.83/share/microsoft/msedge/msedge + 0xafb1c0d)
                                                #10 0x00007f4cc669af08 start_thread (libc.so.6 + 0x9af08)
                                                #11 0x00007f4cc67230ac __clone3 (libc.so.6 + 0x1230ac)
                                                ELF object binary architecture: AMD x86-64
Jun 25 17:01:47 kazuki systemd[1]: systemd-coredump@10-47320-0.service: Deactivated successfully.
Jun 25 17:01:47 kazuki systemd[1]: systemd-coredump@10-47320-0.service: Consumed 738ms CPU time, 511.5M memory peak, 14.1M written to disk.
```
