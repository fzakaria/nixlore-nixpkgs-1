From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 17:03:33 +0000
Message-ID: <282184.c1910624571@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910624571
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Search https://storage.googleapis.com/jax-releases for "cuda11/jaxlib-0.4.23" and you'll find them

With that I was able to find the one for CUDA 11 (cudnn 8.6) and it worked out with this overlay: https://github.com/nixvital/ml-pkgs/blob/dev/cuda11/overlays/jax-family.nix

Need some advice on how to fix `jaxlib-bin` on `master`. Based on @samuela's suggestion, I am thinking about

1. Check the version of cuda, assert on 11.8 / 12.2
2. `cudnn` will be set to `8.6` if cuda is 11.8, or `8.9` if cuda is 12.2
3. Fetch the `.whl` file based on the above version

Does that make sense?
