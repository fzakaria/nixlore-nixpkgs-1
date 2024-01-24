From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 01:17:19 +0000
Message-ID: <282184.c1907188623@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1907188623
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracing the code and I realized that the problem is that this line https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/tsl/platform/default/dso_loader.cc#L57, which in turn calls `dlopen` in https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/tsl/platform/default/load_library.cc#L54 failed for `libcudart.so.<version>`.

Based on [this](https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/third_party/gpus/cuda_configure.bzl#L731), I think the <version> here should be `11.0`. And it turns out that [here](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/python-modules/jaxlib/bin.nix#L184) we already have `patchelf` for `cudatoolkit.lib`, which contains `libcudart.so.11.0`.

Scratching my head again now ...
