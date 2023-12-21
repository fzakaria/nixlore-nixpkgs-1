From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 1.7.0 -> 1.8.0
Date: Thu, 21 Dec 2023 14:40:41 +0000
Message-ID: <273751.c1866390717@nixpkgs.nixlore.dev>
In-Reply-To: <273751@nixpkgs.nixlore.dev>
References: <273751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273751#issuecomment-1866390717
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly re-uploaded tarball. Proposed the fix as:

- [ ] `svt-av1`: https://github.com/NixOS/nixpkgs/pull/275828

Full diff is a few added copyrights:
```
$ diffoscope /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source | cat
--- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source
+++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source
│   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source
├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source
│ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib
│ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib
│ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Common
│ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Common
│ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Common/ASM_NEON
│ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Common/ASM_NEON
│ │ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Common/ASM_NEON/itx_lbd_neon.h
│ │ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Common/ASM_NEON/itx_lbd_neon.h
│ │ │ │ │ @@ -1,9 +1,9 @@
│ │ │ │ │  /*
│ │ │ │ │ - * Copyright © 2018-2021, VideoLAN and dav1d authors
│ │ │ │ │ + * Copyright © 2018-2023, VideoLAN and dav1d authors
│ │ │ │ │   * Copyright © 2018, Two Orioles, LLC
│ │ │ │ │   * All rights reserved.
│ │ │ │ │   *
│ │ │ │ │   * Redistribution and use in source and binary forms, with or without
│ │ │ │ │   * modification, are permitted provided that the following conditions are met:
│ │ │ │ │   *
│ │ │ │ │   * 1. Redistributions of source code must retain the above copyright notice, this
│ │ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Common/ASM_NEON/wiener_convolve_neon.c
│ │ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Common/ASM_NEON/wiener_convolve_neon.c
│ │ │ │ │ @@ -1,9 +1,9 @@
│ │ │ │ │  /*
│ │ │ │ │ - * Copyright (c) 2018, Alliance for Open Media. All rights reserved
│ │ │ │ │ + * Copyright (c) 2023, Alliance for Open Media. All rights reserved
│ │ │ │ │   *
│ │ │ │ │   * This source code is subject to the terms of the BSD 2 Clause License and
│ │ │ │ │   * the Alliance for Open Media Patent License 1.0. If the BSD 2 Clause License
│ │ │ │ │   * was not distributed with this source code in the LICENSE file, you can
│ │ │ │ │   * obtain it at www.aomedia.org/license/software. If the Alliance for Open
│ │ │ │ │   * Media Patent License 1.0 was not distributed with this source code in the
│ │ │ │ │   * PATENTS file, you can obtain it at www.aomedia.org/license/patent.
│ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Encoder
│ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Encoder
│ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Encoder/ASM_NEON
│ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Encoder/ASM_NEON
│ │ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Encoder/ASM_NEON/EbComputeSAD_neon.c
│ │ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Encoder/ASM_NEON/EbComputeSAD_neon.c
│ │ │ │ │ @@ -1,7 +1,18 @@
│ │ │ │ │ +/*
│ │ │ │ │ + * Copyright (c) 2023, Alliance for Open Media. All rights reserved
│ │ │ │ │ + *
│ │ │ │ │ + * This source code is subject to the terms of the BSD 2 Clause License and
│ │ │ │ │ + * the Alliance for Open Media Patent License 1.0. If the BSD 2 Clause License
│ │ │ │ │ + * was not distributed with this source code in the LICENSE file, you can
│ │ │ │ │ + * obtain it at www.aomedia.org/license/software. If the Alliance for Open
│ │ │ │ │ + * Media Patent License 1.0 was not distributed with this source code in the
│ │ │ │ │ + * PATENTS file, you can obtain it at www.aomedia.org/license/patent.
│ │ │ │ │ + */
│ │ │ │ │ +
│ │ │ │ │  #include <arm_neon.h>
│ │ │ │ │  #include "mem_neon.h"
│ │ │ │ │  #include "sum_neon.h"
│ │ │ │ │  #include "common_dsp_rtcd.h"
│ │ │ │ │  #include "aom_dsp_rtcd.h"
│ │ │ │ │  #include "EbComputeSAD_C.h"
│ │ │ │ │  #include "EbUtility.h"
│ │ │ │ │ ├── stat {}
│ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │
│ │ │ │ │ │ -  Size: 76940      Blocks: 152        IO Block: 4096   regular file
│ │ │ │ │ │ +  Size: 77470      Blocks: 152        IO Block: 4096   regular file
│ │ │ │ │ │  Device: 0,30       Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │
│ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Encoder/ASM_NEON/av1_quantize_neon.c
│ │ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Encoder/ASM_NEON/av1_quantize_neon.c
│ │ │ │ │ @@ -1,9 +1,9 @@
│ │ │ │ │  /*
│ │ │ │ │ - * Copyright (c) 2016, Alliance for Open Media. All rights reserved
│ │ │ │ │ + * Copyright (c) 2023, Alliance for Open Media. All rights reserved
│ │ │ │ │   *
│ │ │ │ │   * This source code is subject to the terms of the BSD 2 Clause License and
│ │ │ │ │   * the Alliance for Open Media Patent License 1.0. If the BSD 2 Clause License
│ │ │ │ │   * was not distributed with this source code in the LICENSE file, you can
│ │ │ │ │   * obtain it at www.aomedia.org/license/software. If the Alliance for Open
│ │ │ │ │   * Media Patent License 1.0 was not distributed with this source code in the
│ │ │ │ │   * PATENTS file, you can obtain it at www.aomedia.org/license/patent.
│ │ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Encoder/ASM_NEON/obmc_variance_neon.c
│ │ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Encoder/ASM_NEON/obmc_variance_neon.c
│ │ │ │ │ @@ -1,17 +1,17 @@
│ │ │ │ │  /*
│ │ │ │ │ -* Copyright (c) 2023, Alliance for Open Media. All rights reserved
│ │ │ │ │ -*
│ │ │ │ │ -* This source code is subject to the terms of the BSD 2 Clause License and
│ │ │ │ │ -* the Alliance for Open Media Patent License 1.0. If the BSD 2 Clause License
│ │ │ │ │ -* was not distributed with this source code in the LICENSE file, you can
│ │ │ │ │ -* obtain it at www.aomedia.org/license/software. If the Alliance for Open
│ │ │ │ │ -* Media Patent License 1.0 was not distributed with this source code in the
│ │ │ │ │ -* PATENTS file, you can obtain it at www.aomedia.org/license/patent.
│ │ │ │ │ -*/
│ │ │ │ │ + * Copyright (c) 2023, Alliance for Open Media. All rights reserved
│ │ │ │ │ + *
│ │ │ │ │ + * This source code is subject to the terms of the BSD 2 Clause License and
│ │ │ │ │ + * the Alliance for Open Media Patent License 1.0. If the BSD 2 Clause License
│ │ │ │ │ + * was not distributed with this source code in the LICENSE file, you can
│ │ │ │ │ + * obtain it at www.aomedia.org/license/software. If the Alliance for Open
│ │ │ │ │ + * Media Patent License 1.0 was not distributed with this source code in the
│ │ │ │ │ + * PATENTS file, you can obtain it at www.aomedia.org/license/patent.
│ │ │ │ │ + */
│ │ │ │ │
│ │ │ │ │  #include <arm_neon.h>
│ │ │ │ │  #include "mem_neon.h"
│ │ │ │ │  #include "sum_neon.h"
│ │ │ │ │  #include "aom_dsp_rtcd.h"
│ │ │ │ │
│ │ │ │ │  static INLINE void obmc_variance_8x1_s16_neon(int16x8_t pre_s16, const int32_t *wsrc, const int32_t *mask,
│ │ │ │ │ ├── stat {}
│ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │
│ │ │ │ │ │ -  Size: 15724      Blocks: 32         IO Block: 4096   regular file
│ │ │ │ │ │ +  Size: 15733      Blocks: 32         IO Block: 4096   regular file
│ │ │ │ │ │  Device: 0,30       Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │
│ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │   --- /nix/store/kvizmc9jkxx1ysrlym2m8xxkkgq392y6-source/Source/Lib/Encoder/ASM_NEON/variance_neon.c
│ │ │ │ ├── +++ /nix/store/d7dsrvcaq94f4lfhd8iri01l1jki4wi6-source/Source/Lib/Encoder/ASM_NEON/variance_neon.c
│ │ │ │ │ @@ -1,7 +1,18 @@
│ │ │ │ │ +/*
│ │ │ │ │ +* Copyright (c) 2023, Alliance for Open Media. All rights reserved
│ │ │ │ │ +*
│ │ │ │ │ +* This source code is subject to the terms of the BSD 2 Clause License and
│ │ │ │ │ +* the Alliance for Open Media Patent License 1.0. If the BSD 2 Clause License
│ │ │ │ │ +* was not distributed with this source code in the LICENSE file, you can
│ │ │ │ │ +* obtain it at www.aomedia.org/license/software. If the Alliance for Open
│ │ │ │ │ +* Media Patent License 1.0 was not distributed with this source code in the
│ │ │ │ │ +* PATENTS file, you can obtain it at www.aomedia.org/license/patent.
│ │ │ │ │ +*/
│ │ │ │ │ +
│ │ │ │ │  #include <arm_neon.h>
│ │ │ │ │  #include "mem_neon.h"
│ │ │ │ │  #include "sum_neon.h"
│ │ │ │ │  #include "aom_dsp_rtcd.h"
│ │ │ │ │
│ │ │ │ │  static INLINE void variance_4xh_neon(const uint8_t *src, int src_stride, const uint8_t *ref, int ref_stride, int h,
│ │ │ │ │                                       uint32_t *sse, int *sum) {
│ │ │ │ │ ├── stat {}
│ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │
│ │ │ │ │ │ -  Size: 53838      Blocks: 112        IO Block: 4096   regular file
│ │ │ │ │ │ +  Size: 54359      Blocks: 112        IO Block: 4096   regular file
│ │ │ │ │ │  Device: 0,30       Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │
│ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
