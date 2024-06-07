From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `castxml` binary is broken as it does not correctly link libLLVM
Date: Fri, 07 Jun 2024 17:20:32 +0000
Message-ID: <318055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318055
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Sometime between 23.11 and now, the `castxml` binary broke due to a linking issue.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix run nixpkgs/release-23.11#castxml  # succeeds
$ nix run nixpkgs#castxml
/nix/store/ccz3hkgbf2fi5rylc2xw6iw1ks83lfqf-castxml-0.6.6/bin/castxml: error while loading shared libraries: libLLVM-17.so: cannot open shared object file: No such file or directory
$ nix shell nixpkgs#castxml --command which castxml | xargs ldd
        linux-vdso.so.1 (0x00007ffea9d1e000)
        libclang-cpp.so.17 => /nix/store/wxxgsgjxbnkkyczgf8lkbfrsqiywm8bi-clang-17.0.6-lib/lib/libclang-cpp.so.17 (0x00007f0175a00000)
        libLLVM-17.so => not found
        libstdc++.so.6 => /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6 (0x00007f0175600000)
        libm.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6 (0x00007f01798aa000)
        libgcc_s.so.1 => /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x00007f0179885000)
        libc.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 (0x00007f0175413000)
        libLLVM-17.so => /nix/store/ax9wbqknwawnl21kvkp8l6jn2r6q0l90-llvm-17.0.6-lib/lib/libLLVM-17.so (0x00007f016ca00000)
        /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f017998f000)
        libffi.so.8 => /nix/store/kbg5m7fyi1w23fyfmxjhhzcbd577rpg0-libffi-3.4.6/lib/libffi.so.8 (0x00007f0179872000)
        librt.so.1 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/librt.so.1 (0x00007f017986b000)
        libdl.so.2 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libdl.so.2 (0x00007f0179866000)
        libz.so.1 => /nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib/libz.so.1 (0x00007f0179848000)
        libncursesw.so.6 => /nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib/libncursesw.so.6 (0x00007f01797d4000)
        libxml2.so.2 => /nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib/libxml2.so.2 (0x00007f01758a0000)
```

### Notify maintainers

@AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318055
