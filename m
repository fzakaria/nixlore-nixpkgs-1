From: "binarious" <binarious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reaper can't parse yabridgectl's VSTs
Date: Thu, 04 Apr 2024 05:49:46 +0000
Message-ID: <301445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301445
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`reaper` can't seem to parse `yabridgectl`'s VSTs and crashes on startup.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install any windows VST (in my case Addictive Drums 2)
2. Sync them via `yabridgectl sync`
3. Start reaper

### Expected behavior
Reaper should start and load the VSTs

### Additional context
Journal when the crash happens:
```
Apr 04 07:38:06 nixos-laptop (sd-parse-elf)[4216]: Could not parse number of program headers from core file: invalid `Elf' handle
Apr 04 07:38:06 nixos-laptop systemd-coredump[4215]: Process 4090 (.reaper-wrapped) of user 1002 dumped core.

                                                     Module /nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so without build-id.
                                                     Module /home/recording/.vst3/yabridge/Addictive Drums 2.vst3/Contents/x86_64-linux/Addictive Drums 2.so without build-id.
                                                     Module /home/recording/.vst3/yabridge/Addictive Drums 2.vst3/Contents/x86_64-linux/Addictive Drums 2.so
                                                     Module libgraphite2.so.3 without build-id.
                                                     Module libdatrie.so.1 without build-id.
                                                     Module libpangoft2-1.0.so.0 without build-id.
                                                     Module libselinux.so.1 without build-id.
                                                     Module libharfbuzz.so.0 without build-id.
                                                     Module libthai.so.0 without build-id.
                                                     Module libxcb-shm.so.0 without build-id.
                                                     Module libxcb-render.so.0 without build-id.
                                                     Module libXrender.so.1 without build-id.
                                                     Module libpcre2-8.so.0 without build-id.
                                                     Module libffi.so.8 without build-id.
                                                     Module libjpeg.so.62 without build-id.
                                                     Module libXinerama.so.1 without build-id.
                                                     Module libXrandr.so.2 without build-id.
                                                     Module libXcomposite.so.1 without build-id.
                                                     Module libXfixes.so.3 without build-id.
                                                     Module libXdamage.so.1 without build-id.
                                                     Module libXcursor.so.1 without build-id.
                                                     Module libxkbcommon.so.0 without build-id.
                                                     Module libpangocairo-1.0.so.0 without build-id.
                                                     Module libepoxy.so.0 without build-id.
                                                     Module libfribidi.so.0 without build-id.
                                                     Module libpango-1.0.so.0 without build-id.
                                                     Module libbrotlicommon.so.1 without build-id.
                                                     Module libXdmcp.so.6 without build-id.
                                                     Module libXau.so.6 without build-id.
                                                     Module libGLdispatch.so.0 without build-id.
                                                     Module libGLX.so.0 without build-id.
                                                     Module libexpat.so.1 without build-id.
                                                     Module libbrotlidec.so.1 without build-id.
                                                     Module libpng16.so.16 without build-id.
                                                     Module libbz2.so.1 without build-id.
                                                     Module libz.so.1 without build-id.
                                                     Module libfreetype.so.6 without build-id.
                                                     Module libXext.so.6 without build-id.
                                                     Module libxcb.so.1 without build-id.
                                                     Module libGL.so.1 without build-id.
                                                     Module libfontconfig.so.1 without build-id.
                                                     Module libXi.so.6 without build-id.
                                                     Module libX11.so.6 without build-id.
                                                     Module libgcc_s.so.1 without build-id.
                                                     Module libstdc++.so.6 without build-id.
                                                     Module libasound.so.2 without build-id.
                                                     Stack trace of thread 4095:
                                                     #0  0x00007f0456bc207c __pthread_kill_implementation (libc.so.6 + 0x8d07c)
                                                     #1  0x00007f0456b72e06 raise (libc.so.6 + 0x3de06)
                                                     #2  0x00007f0456b5b8f5 abort (libc.so.6 + 0x268f5)
                                                     #3  0x00007f0456eacc0b _ZN9__gnu_cxx27__verbose_terminate_handlerEv.cold (libstdc++.so.6 + 0xacc0b)
                                                     #4  0x00007f0456ebc21a _ZN10__cxxabiv111__terminateEPFvvE (libstdc++.so.6 + 0xbc21a)
                                                     #5  0x00007f0456ebc285 _ZSt9terminatev (libstdc++.so.6 + 0xbc285)
                                                     #6  0x00007f0455144274 _ZZN12PluginBridgeI11Vst3SocketsISt7jthreadEE23connect_sockets_guardedEvENKUlSt10stop_tokenE_clES4_ (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0xa3274)
                                                     #7  0x00007f0455144312 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN12PluginBridgeI11Vst3SocketsISt7jthreadEE23connect_sockets_guardedEvEUlSt10stop_tokenE_S8_EEEEE6_M_runEv (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0xa3312)
                                                     #8  0x00007f0456ee8683 execute_native_thread_routine (libstdc++.so.6 + 0xe8683)
                                                     #9  0x00007f0456bc0383 start_thread (libc.so.6 + 0x8b383)
                                                     #10 0x00007f0456c4300c __clone3 (libc.so.6 + 0x10e00c)

                                                     Stack trace of thread 4092:
                                                     #0  0x00007f0456c43426 epoll_wait (libc.so.6 + 0x10e426)
                                                     #1  0x00007f045513ea86 _ZN4asio6detail13epoll_reactor3runElRNS0_8op_queueINS0_19scheduler_operationEEE (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0x9da86)
                                                     #2  0x00007f045514279d _ZN4asio6detail9scheduler10do_run_oneERNS0_27conditionally_enabled_mutex11scoped_lockERNS0_21scheduler_thread_infoERKSt10error_code (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0xa179d)
                                                     #3  0x00007f0455132b91 _ZN4asio6detail9scheduler3runERSt10error_code.isra.0 (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0x91b91)
                                                     #4  0x00007f045513305a _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN12PluginBridgeI11Vst3SocketsISt7jthreadEEC4IZN16Vst3PluginBridgeC4ERKN3ghc10filesystem4pathEEUlRN4asio10io_contextERK10PluginInfoE_EE10PluginTypeSE_OT_EUlvE_EEEEE6_M_runEv (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0x9205a)
                                                     #5  0x00007f0456ee8683 execute_native_thread_routine (libstdc++.so.6 + 0xe8683)
                                                     #6  0x00007f0456bc0383 start_thread (libc.so.6 + 0x8b383)
                                                     #7  0x00007f0456c4300c __clone3 (libc.so.6 + 0x10e00c)

                                                     Stack trace of thread 4090:
                                                     #0  0x00007f0456c44b9f accept (libc.so.6 + 0x10fb9f)
                                                     #1  0x00007f0455149ceb _ZN18AdHocSocketHandlerISt7jthreadE7connectEv (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0xa8ceb)
                                                     #2  0x00007f0455136e93 _ZN16Vst3PluginBridgeC1ERKN3ghc10filesystem4pathE (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0x95e93)
                                                     #3  0x00007f04551a54ef yabridge_module_init (/nix/store/qjxj3rgrf865fcd77mj75ygbjciyr66p-yabridge-5.1.0/lib/libyabridge-vst3.so + 0x1044ef)
                                                     #4  0x00007f04556677a5 n/a (/home/recording/.vst3/yabridge/Addictive Drums 2.vst3/Contents/x86_64-linux/Addictive Drums 2.so + 0x117a5)
                                                     ELF object binary architecture: AMD x86-64
```

### Notify maintainers
@ilian @kira-bruneau

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```

Also I'm using `wineWow64Packages.full` (currently wine 9.0).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301445
