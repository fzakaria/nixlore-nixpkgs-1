From: "cgmb" <cgmb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Tue, 02 Apr 2024 18:39:28 +0000
Message-ID: <298388.c2032791130@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2032791130
X-GitHub-Login: cgmb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we drop some of the default GPU targets from `composable_kernel` and just have a small performance loss on the dropped targets?
> 
> A build for all default targets is really large right now (large enough to cause issues #299589), because of `${composable_kernel}/lib/libdevice_operations.a`, weighing in at 3.7 GB with `DEFAULT_GPU_TARGETS=gfx908;gfx90a;gfx940;gfx941;gfx942;gfx1030;gfx1100;gfx1101;gfx1102`.

No, those ISAs all have meaningful differences between them. It might be possible to replace gfx1100, gfx1101 and gfx1102 with gfx11-generic in the future.

If you need to cut down on size, you could consider dropping gfx940 and gfx941. Those ISAs were used for early engineering samples, but all final MI300 hardware uses the gfx942 ISA.
