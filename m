From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Wed, 27 Mar 2024 20:37:45 +0000
Message-ID: <299578.c2023941778@nixpkgs.nixlore.dev>
In-Reply-To: <299578@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#issuecomment-2023941778
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
PR="299578"; \
SYSTEM="x86_64-linux"; \
CUDA_SUPPORT="true"; \
CUDA_CAPABILITIES='[ "7.5" ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 299578 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- cudaPackages.saxpy
- cudaPackagesGoogle.saxpy
- cudaPackages_10.saxpy
