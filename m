From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 12:23:56 +0000
Message-ID: <282184.c1908024132@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1908024132
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that cudaPackagesGoogle points to Cuda 11.8.

For as long as tf is 2.13: https://www.tensorflow.org/install/source#gpu. We should add the comment.

It's possible that jaxlib and tf actually come with different version constraints, I haven't checked.

> and apparently it is downloading the prebuilt binary that is tagged with cuda12. Note that

I guess one then has to pass it (`jaxlib-bin` specifically) `cudaPackages_12`.

> and this quickly leads to the code in tensorflow: https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/tsl/cuda/cudart_stub.cc#L32

Looks like jaxlib is trying to take over a part of the dynamic linker's job instead of just using DT_NEEDED and naturally this doesn't play out smoothly. They probably wanted to defer loading or something
