From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Wed, 30 Oct 2024 15:21:32 +0000
Message-ID: <305891.c2447526422@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2447526422
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This leads to massive slowdown on capable hardware, looking into the overrideAttrs to see what is missing, I suspect it's the nvcc compiler package.

Indeed I don't see `optionals cudaSupport [ cudaPackages.cuda_nvcc ]` in `nativeBuildInputs`. Also it's desirable to remove `cudatoolkit` in `buildInputs`/replace it with individual packages. If you open a PR, could you also please add sunshine to `pkgs/top-level/release-cuda.nix`? Thanks

In future we should be able to detect this kind of mistakes using https://github.com/NixOS/nixpkgs/pull/351679
