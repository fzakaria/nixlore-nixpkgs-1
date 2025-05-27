From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Tue, 27 May 2025 19:48:04 +0000
Message-ID: <400938.c2913809485@nixpkgs.nixlore.dev>
In-Reply-To: <400938@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#issuecomment-2913809485
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400938`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15283927822

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 6 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.xone
- linuxKernel.packages.linux_5_10_hardened.xone
- linuxKernel.packages.linux_5_4.xone
- linuxKernel.packages.linux_5_4_hardened.xone
- linuxPackages_5_10_hardened.xone
- linuxPackages_5_4_hardened.xone

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_15.xone
- linuxPackages_5_15_hardened.xone (linuxKernel.packages.linux_5_15_hardened.xone)

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_6_1.xone
- linuxPackages.xone (linuxKernel.packages.linux_6_12.xone)
- linuxPackages_hardened.xone (linuxPackages_6_12_hardened.xone)
- linuxKernel.packages.linux_6_13.xone
- linuxPackages_6_13_hardened.xone (linuxKernel.packages.linux_6_13_hardened.xone)
- linuxKernel.packages.linux_6_14.xone
- linuxPackages_6_14_hardened.xone (linuxKernel.packages.linux_6_14_hardened.xone)
- linuxPackages_latest.xone (linuxKernel.packages.linux_6_15.xone)
- linuxPackages_6_1_hardened.xone (linuxKernel.packages.linux_6_1_hardened.xone)
- linuxKernel.packages.linux_6_6.xone
- linuxPackages_6_6_hardened.xone (linuxKernel.packages.linux_6_6_hardened.xone)
- linuxPackages_ham.xone (linuxKernel.packages.linux_ham.xone)
- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone, linuxPackages_xanmod_stable.xone)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- xow_dongle-firmware

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_15.xone
<pre>@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash -C /nix/store/g65kb2myl3xm1dq9p0fgndyzwxjhf37i-linux-5.15.184-dev/lib/modules/5.15.184/build M=\$\(sourceRoot\) VERSION=0.3.1 modules
  CC [M]  /build/source/transport/wired.o
  CC [M]  /build/source/transport/dongle.o
  CC [M]  /build/source/transport/mt76.o
  CC [M]  /build/source/bus/bus.o
  CC [M]  /build/source/bus/protocol.o
  CC [M]  /build/source/auth/auth.o
/build/source/transport/mt76.c: In function 'xone_mt76_mac_looks_counterfeit':
/build/source/transport/mt76.c:722:9: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  722 |         for (int i = 0; i < ARRAY_SIZE(xone_counterfeit_macs); i++) {
      |         ^~~
/build/source/transport/mt76.c:722:9: note: use option '-std=c99', '-std=gnu99', '-std=c11' or '-std=gnu11' to compile your code
make[1]: *** [/nix/store/g65kb2myl3xm1dq9p0fgndyzwxjhf37i-linux-5.15.184-dev/lib/modules/5.15.184/source/scripts/Makefile.build:289: /build/source/transport/mt76.o] Error 1
make[1]: *** Waiting for unfinished jobs....
/build/source/transport/dongle.c: In function 'xone_dongle_init':
/build/source/transport/dongle.c:892:46: warning: too many arguments for format [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wformat-extra-args-Wformat-extra-args8;;]
  892 |                         snprintf(fwname, 25, "xow_dongle.bin",
      |                                              ^~~~~~~~~~~~~~~~
make: *** [/nix/store/g65kb2myl3xm1dq9p0fgndyzwxjhf37i-linux-5.15.184-dev/lib/modules/5.15.184/source/Makefile:1914: /build/source] Error 2</pre>

linuxPackages_5_15_hardened.xone
<pre>@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash -C /nix/store/q47mggckdq1aa5kh94zzwxz74g70xy18-linux-hardened-5.15.183-dev/lib/modules/5.15.183-hardened1/build M=\$\(sourceRoot\) VERSION=0.3.1 modules
  CC [M]  /build/source/transport/wired.o
  CC [M]  /build/source/transport/dongle.o
  CC [M]  /build/source/transport/mt76.o
  CC [M]  /build/source/bus/bus.o
  CC [M]  /build/source/bus/protocol.o
/build/source/transport/dongle.c: In function 'xone_dongle_init':
/build/source/transport/dongle.c:892:46: warning: too many arguments for format [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wformat-extra-args-Wformat-extra-args8;;]
  892 |                         snprintf(fwname, 25, "xow_dongle.bin",
      |                                              ^~~~~~~~~~~~~~~~
/build/source/transport/mt76.c: In function 'xone_mt76_mac_looks_counterfeit':
/build/source/transport/mt76.c:722:9: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  722 |         for (int i = 0; i < ARRAY_SIZE(xone_counterfeit_macs); i++) {
      |         ^~~
/build/source/transport/mt76.c:722:9: note: use option '-std=c99', '-std=gnu99', '-std=c11' or '-std=gnu11' to compile your code
  CC [M]  /build/source/auth/auth.o
make[1]: *** [/nix/store/q47mggckdq1aa5kh94zzwxz74g70xy18-linux-hardened-5.15.183-dev/lib/modules/5.15.183-hardened1/source/scripts/Makefile.build:289: /build/source/transport/mt76.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [/nix/store/q47mggckdq1aa5kh94zzwxz74g70xy18-linux-hardened-5.15.183-dev/lib/modules/5.15.183-hardened1/source/Makefile:1914: /build/source] Error 2</pre>

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 16 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.xone
- linuxKernel.packages.linux_5_10_hardened.xone
- linuxKernel.packages.linux_5_4.xone
- linuxKernel.packages.linux_5_4_hardened.xone
- linuxKernel.packages.linux_lqx.xone
- linuxKernel.packages.linux_xanmod.xone
- linuxKernel.packages.linux_xanmod_latest.xone
- linuxKernel.packages.linux_xanmod_stable.xone
- linuxKernel.packages.linux_zen.xone
- linuxPackages_5_10_hardened.xone
- linuxPackages_5_4_hardened.xone
- linuxPackages_lqx.xone
- linuxPackages_xanmod.xone
- linuxPackages_xanmod_latest.xone
- linuxPackages_xanmod_stable.xone
- linuxPackages_zen.xone

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_15.xone
- linuxPackages_5_15_hardened.xone (linuxKernel.packages.linux_5_15_hardened.xone)

  :white_check_mark: 15 packages built:

- linuxKernel.packages.linux_6_1.xone
- linuxPackages.xone (linuxKernel.packages.linux_6_12.xone)
- linuxPackages_hardened.xone (linuxPackages_6_12_hardened.xone)
- linuxKernel.packages.linux_6_13.xone
- linuxPackages_6_13_hardened.xone (linuxKernel.packages.linux_6_13_hardened.xone)
- linuxKernel.packages.linux_6_14.xone
- linuxPackages_6_14_hardened.xone (linuxKernel.packages.linux_6_14_hardened.xone)
- linuxPackages_latest.xone (linuxKernel.packages.linux_6_15.xone)
- linuxPackages_6_1_hardened.xone (linuxKernel.packages.linux_6_1_hardened.xone)
- linuxKernel.packages.linux_6_6.xone
- linuxPackages_6_6_hardened.xone (linuxKernel.packages.linux_6_6_hardened.xone)
- linuxPackages_ham.xone (linuxKernel.packages.linux_ham.xone)
- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)
- xow_dongle-firmware

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_15.xone
<pre>@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash -C /nix/store/ba3xnj9b80gwr4120pp9dwmdr7sszyc4-linux-5.15.184-dev/lib/modules/5.15.184/build M=\$\(sourceRoot\) VERSION=0.3.1 modules
  CC [M]  /build/source/transport/wired.o
  CC [M]  /build/source/transport/dongle.o
  CC [M]  /build/source/transport/mt76.o
  CC [M]  /build/source/bus/bus.o
  CC [M]  /build/source/bus/protocol.o
/build/source/transport/mt76.c: In function 'xone_mt76_mac_looks_counterfeit':
/build/source/transport/mt76.c:722:9: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  722 |         for (int i = 0; i < ARRAY_SIZE(xone_counterfeit_macs); i++) {
      |         ^~~
/build/source/transport/mt76.c:722:9: note: use option '-std=c99', '-std=gnu99', '-std=c11' or '-std=gnu11' to compile your code
  CC [M]  /build/source/auth/auth.o
make[1]: *** [/nix/store/ba3xnj9b80gwr4120pp9dwmdr7sszyc4-linux-5.15.184-dev/lib/modules/5.15.184/source/scripts/Makefile.build:289: /build/source/transport/mt76.o] Error 1
make[1]: *** Waiting for unfinished jobs....
/build/source/transport/dongle.c: In function 'xone_dongle_init':
/build/source/transport/dongle.c:892:46: warning: too many arguments for format [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wformat-extra-args-Wformat-extra-args8;;]
  892 |                         snprintf(fwname, 25, "xow_dongle.bin",
      |                                              ^~~~~~~~~~~~~~~~
make: *** [/nix/store/ba3xnj9b80gwr4120pp9dwmdr7sszyc4-linux-5.15.184-dev/lib/modules/5.15.184/source/Makefile:1914: /build/source] Error 2</pre>

linuxPackages_5_15_hardened.xone
<pre>build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash -C /nix/store/wz1avc4qcr00jwb30vxhrd6vwamdrfyn-linux-hardened-5.15.183-dev/lib/modules/5.15.183-hardened1/build M=\$\(sourceRoot\) VERSION=0.3.1 modules
  CC [M]  /build/source/transport/wired.o
  CC [M]  /build/source/transport/dongle.o
  CC [M]  /build/source/transport/mt76.o
  CC [M]  /build/source/bus/bus.o
/build/source/transport/dongle.c: In function 'xone_dongle_init':
/build/source/transport/dongle.c:892:46: warning: too many arguments for format [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wformat-extra-args-Wformat-extra-args8;;]
  892 |                         snprintf(fwname, 25, "xow_dongle.bin",
      |                                              ^~~~~~~~~~~~~~~~
/build/source/transport/mt76.c: In function 'xone_mt76_mac_looks_counterfeit':
/build/source/transport/mt76.c:722:9: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  722 |         for (int i = 0; i < ARRAY_SIZE(xone_counterfeit_macs); i++) {
      |         ^~~
/build/source/transport/mt76.c:722:9: note: use option '-std=c99', '-std=gnu99', '-std=c11' or '-std=gnu11' to compile your code
  CC [M]  /build/source/bus/protocol.o
make[1]: *** [/nix/store/wz1avc4qcr00jwb30vxhrd6vwamdrfyn-linux-hardened-5.15.183-dev/lib/modules/5.15.183-hardened1/source/scripts/Makefile.build:289: /build/source/transport/mt76.o] Error 1
make[1]: *** Waiting for unfinished jobs....
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
make: *** [/nix/store/wz1avc4qcr00jwb30vxhrd6vwamdrfyn-linux-hardened-5.15.183-dev/lib/modules/5.15.183-hardened1/source/Makefile:1914: /build/source] Error 2</pre>
