From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `magma` doesn't set GPU_TARGET properly
Date: Sat, 16 Mar 2024 17:47:27 +0000
Message-ID: <296458.c2002061208@nixpkgs.nixlore.dev>
In-Reply-To: <296458@nixpkgs.nixlore.dev>
References: <296458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296458#issuecomment-2002061208
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm, is this the Nix code you see issue with?
```
./pkgs/development/libraries/science/math/magma/generic.nix
41-  # For ROCm
42-  # NOTE: The hip.gpuTargets are prefixed with "gfx" instead of "sm" like cudaFlags.realArches.
43-  #   For some reason, Magma's CMakeLists.txt file does not handle the "gfx" prefix, so we must
44-  #   remove it.
45:  rocmArches = lists.map (x: strings.removePrefix "gfx" x) rocmPackages.clr.gpuTargets;
46-  supportedRocmArches = lists.intersectLists rocmArches supportedGpuTargets;
47-  unsupportedRocmArches = lists.subtractLists supportedRocmArches rocmArches;
```
