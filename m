From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-npu-driver
Date: Sun, 17 Nov 2024 08:03:05 +0000
Message-ID: <348739.c2481011274@nixpkgs.nixlore.dev>
In-Reply-To: <348739@nixpkgs.nixlore.dev>
References: <348739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348739#issuecomment-2481011274
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after reading https://github.com/NixOS/nixpkgs/issues/287764 I think the issue is in a different place, CC @SomeoneSerge.

I have a minimal NixOS setup, nothing but the driver, openvino, level-zero

This is ldd of level-zero and openvino, they seem to point to different `libstdc++.so.6`
```
root@nixos:~/lore/ > ldd /nix/store/9fgniggdbmqfz1i849fbvfc7a02j7qih-openvino-2024.4.1/runtime/lib/intel64/libopenvino_intel_npu_plugin.so
/nix/store/9fgniggdbmqfz1i849fbvfc7a02j7qih-openvino-2024.4.1/runtime/lib/intel64/libopenvino_intel_npu_plugin.so: /nix/store/zrf9waqkpibfp8rlcc92zi2md8isprpx-gcc-12.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.32' not found (required by /nix/store/in99fi35k65maz0n521sinwqgbqqbkrl-level-zero-1.18.3/lib/libze_loader.so.1)
        linux-vdso.so.1 (0x00007fc872726000)
        libopenvino.so.2441 => /nix/store/9fgniggdbmqfz1i849fbvfc7a02j7qih-openvino-2024.4.1/runtime/lib/intel64/libopenvino.so.2441 (0x00007fc871400000)
        libdl.so.2 => /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib/libdl.so.2 (0x00007fc87271b000)
        libtbb.so.12 => /nix/store/2v7ljf8fqxknlnmr1l09f61q1vm272fb-tbb-2021.5.0/lib/libtbb.so.12 (0x00007fc8726c4000)
        libze_loader.so.1 => /nix/store/in99fi35k65maz0n521sinwqgbqqbkrl-level-zero-1.18.3/lib/libze_loader.so.1 (0x00007fc8712f4000)
        libstdc++.so.6 => /nix/store/zrf9waqkpibfp8rlcc92zi2md8isprpx-gcc-12.4.0-lib/lib/libstdc++.so.6 (0x00007fc871000000)
        libm.so.6 => /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib/libm.so.6 (0x00007fc870f19000)
        libgcc_s.so.1 => /nix/store/zrf9waqkpibfp8rlcc92zi2md8isprpx-gcc-12.4.0-lib/lib/libgcc_s.so.1 (0x00007fc8723df000)
        libc.so.6 => /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib/libc.so.6 (0x00007fc870d20000)
        /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007fc872728000)
root@nixos:~/lore/ > ldd /nix/store/in99fi35k65maz0n521sinwqgbqqbkrl-level-zero-1.18.3/lib/libze_loader.so.1
        linux-vdso.so.1 (0x00007fbf0ba99000)
        libdl.so.2 => /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib/libdl.so.2 (0x00007fbf0b982000)
        libstdc++.so.6 => /nix/store/s94fwp43xhzkvw8l8nqslskib99yifzi-gcc-13.3.0-lib/lib/libstdc++.so.6 (0x00007fbf0b600000)
        libm.so.6 => /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib/libm.so.6 (0x00007fbf0b89b000)
        libgcc_s.so.1 => /nix/store/s94fwp43xhzkvw8l8nqslskib99yifzi-gcc-13.3.0-lib/lib/libgcc_s.so.1 (0x00007fbf0b876000)
        libc.so.6 => /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib/libc.so.6 (0x00007fbf0b407000)
        /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007fbf0ba9b000)
```
https://github.com/NixOS/nixpkgs/blame/d211936a6614051aa950cf92290a500a350872e8/pkgs/by-name/op/openvino/package.nix#L39
