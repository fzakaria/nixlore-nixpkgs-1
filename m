From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-hardware-analyzer: 4.2.0 -> 4.4.1
Date: Fri, 08 Nov 2024 18:23:14 +0000
Message-ID: <353436.c2465486324@nixpkgs.nixlore.dev>
In-Reply-To: <353436@nixpkgs.nixlore.dev>
References: <353436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353436#issuecomment-2465486324
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's failing on aarch64-linux.
```bash
  715 |                     a.val[1] = vrev64q_u16(a.val[1]);
      |                                            ~~~~~~~^
      |                                                   |
      |                                                   __Uint64x2_t
/nix/store/rsqi0h743vzhnmsby3rvxdqbcfbq3p6q-gcc-13.3.0/lib/gcc/aarch64-unknown-linux-gnu/13.3.0/include/arm_neon.h:20088:25: note:   initializing argument 1 of 'uint16x8_t vrev64q_u16(uint16x8_t)'
20088 | vrev64q_u16 (uint16x8_t __a)
      |              ~~~~~~~~~~~^~~
/build/source/plugins/hawkeye/src/sbox_database.cpp: In function 'smallset_t hal::hawkeye::{anonymous}::smallset_init_full(u32)':
/build/source/plugins/hawkeye/src/sbox_database.cpp:868:56: error: cannot convert '__Uint64x2_t' to 'uint32x4_t'
  868 |                     return {vsetq_lane_u32(0xFFFFFFFF, tmp, 0), vdupq_n_u64(0)};
      |                                                        ^~~
      |                                                        |
      |                                                        __Uint64x2_t
/nix/store/rsqi0h743vzhnmsby3rvxdqbcfbq3p6q-gcc-13.3.0/lib/gcc/aarch64-unknown-linux-gnu/13.3.0/include/arm_neon.h:3018:45: note:   initializing argument 2 of 'uint32x4_t vsetq_lane_u32(uint32_t, uint32x4_t, int)'
 3018 | vsetq_lane_u32 (uint32_t __elem, uint32x4_t __vec, const int __index)
      |                                  ~~~~~~~~~~~^~~~~
/build/source/plugins/hawkeye/src/sbox_database.cpp:868:79: error: could not convert '{<expression error>, vdupq_n_u64(0)}' from '<brace-enclosed initializer list>' to 'smallset_t' {aka 'uint64x2x2_t'}
  868 |                     return {vsetq_lane_u32(0xFFFFFFFF, tmp, 0), vdupq_n_u64(0)};
      |                                                                               ^
      |                                                                               |
      |                                                                               <brace-enclosed initializer list>
/build/source/plugins/hawkeye/src/sbox_database.cpp:877:52: error: cannot convert '__Uint64x2_t' to 'uint16x8_t'
  877 |                     return {vsetq_lane_u16(0xFFFF, tmp, 0), vdupq_n_u64(0)};
      |                                                    ^~~
      |                                                    |
      |                                                    __Uint64x2_t
/nix/store/rsqi0h743vzhnmsby3rvxdqbcfbq3p6q-gcc-13.3.0/lib/gcc/aarch64-unknown-linux-gnu/13.3.0/include/arm_neon.h:3011:45: note:   initializing argument 2 of 'uint16x8_t vsetq_lane_u16(uint16_t, uint16x8_t, int)'
 3011 | vsetq_lane_u16 (uint16_t __elem, uint16x8_t __vec, const int __index)
      |                                  ~~~~~~~~~~~^~~~~
/build/source/plugins/hawkeye/src/sbox_database.cpp:877:75: error: could not convert '{<expression error>, vdupq_n_u64(0)}' from '<brace-enclosed initializer list>' to 'smallset_t' {aka 'uint64x2x2_t'}
  877 |                     return {vsetq_lane_u16(0xFFFF, tmp, 0), vdupq_n_u64(0)};
      |                                                                           ^
      |                                                                           |
      |                                                                           <brace-enclosed initializer list>
/build/source/plugins/hawkeye/src/sbox_database.cpp:886:49: error: cannot convert '__Uint64x2_t' to 'uint8x16_t'
  886 |                     return {vsetq_lane_u8(0xFF, tmp, 0), vdupq_n_u64(0)};
      |                                                 ^~~
      |                                                 |
      |                                                 __Uint64x2_t
/nix/store/rsqi0h743vzhnmsby3rvxdqbcfbq3p6q-gcc-13.3.0/lib/gcc/aarch64-unknown-linux-gnu/13.3.0/include/arm_neon.h:3004:43: note:   initializing argument 2 of 'uint8x16_t vsetq_lane_u8(uint8_t, uint8x16_t, int)'
 3004 | vsetq_lane_u8 (uint8_t __elem, uint8x16_t __vec, const int __index)
      |                                ~~~~~~~~~~~^~~~~
/build/source/plugins/hawkeye/src/sbox_database.cpp:886:72: error: could not convert '{<expression error>, vdupq_n_u64(0)}' from '<brace-enclosed initializer list>' to 'smallset_t' {aka 'uint64x2x2_t'}
  886 |                     return {vsetq_lane_u8(0xFF, tmp, 0), vdupq_n_u64(0)};
      |                                                                        ^
      |                                                                        |
      |                                                                        <brace-enclosed initializer list>
```
