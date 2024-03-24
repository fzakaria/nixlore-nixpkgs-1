From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.6.2 -> 1.7.1
Date: Sun, 24 Mar 2024 14:26:49 +0000
Message-ID: <296653.rc1536829663@nixpkgs.nixlore.dev>
In-Reply-To: <296653.rc1527571665@nixpkgs.nixlore.dev>
References: <296653@nixpkgs.nixlore.dev> <296653.rc1527571665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296653#discussion_r1536829663
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix

I didn't mention this but my latest tests where doing teh following
```
  inherit (cudaPackages) cuda_nvcc cudaFlags cuda_cudart;
  forBuild = p: p.__spliced.pkgsBuildHost or p;
  cudaEnv = symlinkJoin {
      name = "meilisearch-cuda-env";
      paths = [ (forBuild cuda_nvcc) cuda_cudart ];
  };

...

  buildFeatures = lib.optional cudaSupport ["cuda"];
  env.CUDA_ROOT = lib.optionalString cudaSupport "${cudaEnv}";
  env.CUDA_COMPUTE_CAP = cudaFlags.dropDot (lib.head cudaFlags.cudaCapabilities);
```
