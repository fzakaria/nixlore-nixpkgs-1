From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Mon, 13 Nov 2023 17:49:27 +0000
Message-ID: <267247.rc1391470984@nixpkgs.nixlore.dev>
In-Reply-To: <267247.rc1391442875@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev> <267247.rc1391442875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1391470984
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix

Wouldn't a simple test that `cudaPackages.cuda_compat` exists, as we do here, be sufficient? Basically, if there's a CUDA cuda_compat redist package available, we do that. Maybe we can add a test to see if we're not cross-compiling.

I personally think changing `pkgs.addOpenGLRunpath` would make sense, as what we do is mostly to "extend" the usual path `/run/opengl-driver` to find cuda_compat's `libcuda.so`. But we noticed that some packages are using e.g. the attribute `addOpenGLRunpath.driverLink`, so we must be careful to not change the interface of the derivation.
