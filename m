From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 19:45:54 +0000
Message-ID: <406740.rc2124778578@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124778578
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
> @@ -0,0 +1,87 @@
> [...]
> +                  // lib.optionalAttrs (p.minCudaVersion or null != null) {
> +                    ">=" = p.minCudaVersion;
> +                  };
> +              }
> +              // lib.optionalAttrs (p.cudnnVersion or null != null) {
> +                "cudnn"."<" = nextVersion p.cudnnVersion;
> +                "cudnn".">=" = p.cudnnVersion;
> +              };

```suggestion
              {
                "cuda" =
                  lib.optionalAttrs (p ? maxCudaVersion) {
                    "<" = nextVersion p.maxCudaVersion;
                  }
                  // lib.optionalAttrs (p ? minCudaVersion) {
                    ">=" = p.minCudaVersion;
                  };
              }
              // lib.optionalAttrs (p ? cudnnVersion) {
                "cudnn"."<" = nextVersion p.cudnnVersion;
                "cudnn".">=" = p.cudnnVersion;
              };
```
So, `cuda` is always present but may have no constraints, and if `cudnn` is present it has both lower and upper bounds?
