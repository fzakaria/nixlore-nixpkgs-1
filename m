From: "haunt98" <haunt98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qmk: fixup avr CFLAGS for darwin, add smoke test
Date: Fri, 01 Mar 2024 04:21:48 +0000
Message-ID: <273047.c1972480970@nixpkgs.nixlore.dev>
In-Reply-To: <273047@nixpkgs.nixlore.dev>
References: <273047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273047#issuecomment-1972480970
X-GitHub-Login: haunt98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @emilytrau, thanks for the PR.

I have problem building for my board dz60rgb_wkl

```sh
Processor: atmega32u4
Bootloader: lufa-ms
```

Command:

`qmk flash -c -kb dztech/dz60rgb_wkl/v2_1`

Error:

```txt
Linking: .build/dztech_dz60rgb_wkl_v2_1_haunt98.elf                                                 [ERRORS]
 |
 | /nix/store/b9s2hq9ya724s8cz4j221fmb4g79afn9-avr-binutils-2.40/bin/avr-ld: /nix/store/9di9vdaigfbwp2yg21jka8sa5n30l7x9-avr-libc-avr-2.1.0/avr/lib/libc.a(calloc.o): in function `calloc':
 | calloc.c:(.text.avr-libc+0x8): undefined reference to `__mulhi3'
 | collect2: error: ld returned 1 exit status
 |
make[1]: *** [builddefs/common_rules.mk:280: .build/dztech_dz60rgb_wkl_v2_1_haunt98.elf] Error 1
```

Searching through the Internet, I came across your PR :D will your PR fix this issue?

I use qmk nix on macOS M1 (aarch64)
