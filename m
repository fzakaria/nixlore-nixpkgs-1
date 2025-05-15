From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Thu, 15 May 2025 01:58:36 +0000
Message-ID: <392673.c2881996298@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2881996298
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f2fs-tools also fails for me. I guess I just don't depend on that.

```console
$ nix build --print-out-paths .#nixosConfigurations.nas.config.system.build.toplevel
/nix/store/qsb54cy47bv4xlxdr2zbrnzl7mfmyl3n-nixos-system-nas-25.05.20250511.7765172
$ nix build .#nixosConfigurations.nas.pkgs.f2fs-tools
error: builder for '/nix/store/ki3r970icd0z6ngxy5l8ccpk2wb4y3nr-f2fs-tools-1.16.0.drv' failed with exit code 2;
       last 25 log lines:
       > (.text+0x14a): undefined reference to `pcre2_serialize_encode_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x211): undefined reference to `pcre2_serialize_free_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_data_free.localalias':
       > (.text+0x27b): undefined reference to `pcre2_code_free_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x289): undefined reference to `pcre2_match_data_free_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_match':
       > (.text+0x327): undefined reference to `pcre2_match_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_cmp':
       > (.text+0x3ba): undefined reference to `pcre2_pattern_info_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x3d1): undefined reference to `pcre2_pattern_info_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_load_mmap':
       > (.text+0x5ef): undefined reference to `pcre2_serialize_get_number_of_codes_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x618): undefined reference to `pcre2_serialize_decode_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x62e): undefined reference to `pcre2_match_data_create_from_pattern_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_prepare_data':
       > (.text+0x6e4): undefined reference to `pcre2_compile_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x6fe): undefined reference to `pcre2_match_data_create_from_pattern_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_format_error':
       > (.text+0x85c): undefined reference to `pcre2_get_error_message_8'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:453: fsck.f2fs] Error 1
       > make[2]: Leaving directory '/build/source/fsck'
       > make[1]: *** [Makefile:418: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:350: all] Error 2
       For full logs, run:
         nix log /nix/store/ki3r970icd0z6ngxy5l8ccpk2wb4y3nr-f2fs-tools-1.16.0.drv
```
