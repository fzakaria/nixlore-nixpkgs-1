From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Mon, 01 Apr 2024 23:24:01 +0000
Message-ID: <298388.c2030780257@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2030780257
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, `composable_kernel` doesn't need additional changes to get the same compatibility improvement. As explained in the response in 4., the changes in the HIP runtime covers most cases, which includes `composable_kernel`. I have read through the codebase of `composable_kernel` and concluded that `composable_kernel` relies solely on the HIP runtime to decide what GPU code to execute, so patches to the HIP runtime is enough. I have verified this by passing the `composable_kernel` test suite on my GPU with this set of patches.

Could we drop some of the default GPU targets from `composable_kernel` and just have a small performance loss on the dropped targets?

A build for all default targets  is really large right now (large enough to cause issues https://github.com/NixOS/nixpkgs/pull/299589), because of
`${composable_kernel}/lib/libdevice_operations.a`, weighing in at 3.7 GB with `DEFAULT_GPU_TARGETS=gfx908;gfx90a;gfx940;gfx941;gfx942;gfx1030;gfx1100;gfx1101;gfx1102`.

When I, for example, just compile for `gpuTargets = ["gfx908" "gfx1030" "gfx1100"]` that goes down to 1.9 GB. The build times are also much lower of course.
