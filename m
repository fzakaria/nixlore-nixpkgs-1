From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Sun, 23 Jun 2024 23:53:39 +0000
Message-ID: <305920.c2185365712@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2185365712
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> NIXPKGS_ALLOW_BROKEN=1 nix build --impure .#rocmPackages.composable_kernel
warning: Git tree '/home/gavinzhao/CS/Nix/nixpkgs' is dirty
> du -hs result/
1.3G	result/
```

The compression savings are real! I also tested that `llama-cpp` works.

@mschwaig Could you please run `nixpkgs-review` again?

The current situation is that if we upgrade _just_ the ROCm runtime and compiler to 6.1.2, we can get a cachable `composable_kernel`. Then, the question is should we upgrade the entire ROCm stack to 6.1.2 as well, or just upgrade the runtime and compiler to 6.1.2 and leave the rest on 6.0.2? Theoretically the latter should still work, at least `llama-cpp` runs fine for me.
