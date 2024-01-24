From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 04:14:07 +0000
Message-ID: <282184.c1907348710@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1907348710
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry if I did not make it clear. jaxlib-bin can be successfully built on my system. The problem is similar to jaxlib, as it cannot be used with CUDA. It just prompts a different error.

Yup, totally with you there. Now if jaxlib-bin didn't build successfully that'd be an easier fix... Debugging with jaxlib-bin can be convenient since it offers "known-good" binaries to work with.

> Based on [this](https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/third_party/gpus/cuda_configure.bzl#L731), I think the here should be 11.0. And it turns out that [here](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/python-modules/jaxlib/bin.nix#L184) we already have patchelf for cudatoolkit.lib, which contains libcudart.so.11.0.

Hmm, ok this is where `LD_DEBUG=libs` output ought to point the way. But looking through the logs you posted earlier it, I'm not able to find the string `libcudart` anywhere... Would you mind posting the `LD_DEBUG=libs` logs for the `jaxlib-bin` version?

OOC how did you come to conclude that libcudart.so.<version> is the failing lookup? It's a perfectly sensible conclusion since just about every CUDA package ever has to load it, but just curious re your methodology.
