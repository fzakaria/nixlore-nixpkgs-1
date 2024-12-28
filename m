From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Sat, 28 Dec 2024 18:51:16 +0000
Message-ID: <356535.c2564402277@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2564402277
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into making a package of [24.35.30872.22](https://github.com/intel/compute-runtime/releases/tag/24.35.30872.22) (the last release supporting legacy iGPUs), but for some reason I'm getting:

```
[AVHWDeviceContext @ 0x2ed45bc0] Failed to get number of OpenCL platforms: -1001.
```

from FFmpeg with it, despite `clinfo` reporting the device just fine. This is different from the version of i-c-r that we have in 24.05 - that works just fine.

It also seems theoretically possible to make a combined package of legacy + modern intel-compute-runtimes, since Intel smartly renamed everything `_legacy` on the legacy side, thus avoiding name clashes inside `/run/opengl-driver`. Here's what a "legacy" build of the 24.35.X branch looks like

```
$ tree result
result
├── bin
│   └── ocloc-24.35.0
├── etc
│   └── OpenCL
│       └── vendors
│           └── intel_legacy1.icd
├── include
│   └── level_zero
│       └── zet_intel_gpu_debug.h
└── lib
    ├── intel-opencl
    │   └── libigdrcl_legacy1.so
    └── libocloc_legacy1.so
```

I have only so much knowledge about all this, so I haven't figured out why my package no worky with jellyfin-ffmpeg. :confused: I might revisit it another day.

In any case, we should give this bug attention, since it affects more than just Jellyfin: OpenCL is broken on 24.11 for people using older, but not-that-old Intel iGPUs.
