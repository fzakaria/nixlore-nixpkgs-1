From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Thu, 11 Apr 2024 11:21:54 +0000
Message-ID: <302300.c2049466832@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2049466832
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'ld love to see zstd support. But as others mentioned xz generally seems to have a better compression ratio than zstd. I hope the suggestions from @aviallon can make a difference.

The hit on the firmware is IMHO pretty bad since most people running on hardware will need at least one binary blob from the standard linux nonfree firmware package.

I was thinking about splitting it because some of the bigger blobs from unpopular vendors are used very rarely anyway:

```
[…]
   2.58 MiB result/lib/firmware/bnx2x
   3.94 MiB result/lib/firmware/radeon
   4.57 MiB result/lib/firmware/cxgb4
   4.80 MiB result/lib/firmware/liquidio
   6.08 MiB result/lib/firmware/cypress
   6.20 MiB result/lib/firmware/cirrus
   6.52 MiB result/lib/firmware/ath12k
   7.58 MiB result/lib/firmware/rtw89
   8.67 MiB result/lib/firmware/ti-connectivity
  11.99 MiB result/lib/firmware/brcm
  14.74 MiB result/lib/firmware/dpaa2
  19.44 MiB result/lib/firmware/ath10k
  20.43 MiB result/lib/firmware/qed
  25.87 MiB result/lib/firmware/i915
  34.94 MiB result/lib/firmware/mediatek
  43.37 MiB result/lib/firmware/ath11k
  58.95 MiB result/lib/firmware/intel
  60.94 MiB result/lib/firmware/amdgpu
  64.19 MiB result/lib/firmware/nvidia
  80.99 MiB result/lib/firmware/mrvl
  81.63 MiB result/lib/firmware/mellanox
 140.34 MiB result/lib/firmware/netronome
 151.34 MiB result/lib/firmware/qcom
   1.05 GiB total
```

For instance, we could split it loosely based on how Debian is currently doing it: https://packages.debian.org/search?suite=sid&searchon=names&keywords=firmware
