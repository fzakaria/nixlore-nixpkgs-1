From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectacle: fix cuda support
Date: Sun, 26 May 2024 22:12:21 +0000
Message-ID: <314902.c2132411969@nixpkgs.nixlore.dev>
In-Reply-To: <314902@nixpkgs.nixlore.dev>
References: <314902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314902#issuecomment-2132411969
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be that this PR is obsolete with #314691?

Trying to build this PR I get the following error:
```
opencv> CMake Error at modules/core/CMakeLists.txt:158 (message):
opencv>   CUDA: OpenCV requires enabled 'cudev' module from 'opencv_contrib'
opencv>   repository: https://github.com/opencv/opencv_contrib
opencv>
opencv>
opencv> -- Configuring incomplete, errors occurred!
```

I get this when I was using it in my nixos config with `nixpkgs.config.cudaSupport = true;` and also by running `nix-build -A kdePackages.spectacle` with only `cudaSupport` & `allowUnfree` enabled in my `~/.config/nixpkgs/config.nix`. Though adding `cuda_cudart` and `cuda_nvcc` to spectacle no longer works with it as well.
