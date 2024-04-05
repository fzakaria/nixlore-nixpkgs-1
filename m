From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Fri, 05 Apr 2024 15:43:48 +0000
Message-ID: <301780.c2040130132@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#issuecomment-2040130132
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> first time I see the word splayed sry, does this mean I should remove cuda_cudart from the list ?

Rather the opposite: remove `cudatoolkit`, keep `cuda_cudart`, add `cuda_nvcc` to native. You might also need `libcublas`, etc. They're the same content as `cudatoolkit` but decomposed into smaller packages

> Do you have an example to link ? I see that av512 is recorded at lib/systems/architectures.nix

Here's a random example for github code search:
https://github.com/NixOS/nixpkgs/blob/5a64777bac81e0e8ccfc61ab02b8b8c00abe78cd/pkgs/development/libraries/elpa/default.nix#L4-L6

But it's OK (probably even better) to reserve this for a separate PR and focus on CUDA here
