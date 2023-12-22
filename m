From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Fri, 22 Dec 2023 01:29:14 +0000
Message-ID: <272569.c1867118520@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1867118520
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This:
https://github.com/NixOS/nixpkgs/blob/bfbfb344598544058481e254b9f0f174d05b5e6a/pkgs/by-name/ll/llama-cpp/package.nix#L39
needs to be rewritten like so: https://github.com/NixOS/nixpkgs/blob/bfbfb344598544058481e254b9f0f174d05b5e6a/pkgs/development/libraries/opencv/4.x.nix#L90-L93 https://github.com/NixOS/nixpkgs/blob/bfbfb344598544058481e254b9f0f174d05b5e6a/pkgs/development/libraries/opencv/4.x.nix#L244

At least until https://github.com/NixOS/nixpkgs/issues/226165 had been addressed

If anybody gets around to do this, please try also to remove any references to the deprecated `cudaPackages.cudatoolkit`: https://github.com/NixOS/nixpkgs/blob/bfbfb344598544058481e254b9f0f174d05b5e6a/pkgs/by-name/ll/llama-cpp/package.nix#L26-L36

Instead, add `cuda_nvcc` to `nativeBuildInputs`, and normal libraries (`cuda_cudart`, `libcublas`, etc) to `buildInputs`.

Thanks!
