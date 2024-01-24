From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 22:35:05 +0000
Message-ID: <282184.c1909026617@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1909026617
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this moment, with the help of @samuela and @SomeoneSerge (Thanks!), I think I might have a solution to this.

## What is clear?

TLTR: We can now use `jaxlib-bin` (version 0.4.23) on `master`, if you apply an overlay to point `cudaPackagesGoogle` to `cudaPackages_12_2`.

**NOTE**: usually you will also need `jax` alongside `jaxlib-bin`. It works on `master`, but you will have to disable the unit tests and import test. See below in "what is still unclear".

Detailed explanation:

1. `jaxlib-bin` download a prebuilt binary, which defers loading of `libcudart.so.<version>` at runtime via `dlopen` dynamically.
2. The prebuilt binary is built against `CUDA 12.2`, meaning that `dlopen` will look for `libcudart.so.12`.
3. Also, there is another check to make sure that the CUDA version is exactly `12.2` (i.e. 12.1 and 12.0 will not work).
4. Currently, `jaxlib-bin` uses `cudaPacakgesGoogle`, which is designed for `tensorflow`. The current `tensorflow` needs `11.8` instead of `12.2`. However, if your environment does not require `tensorflow`, just point `cudaPackagesGoogle` to `12.2` and everything should work out.

## What is still unclear?

1. Even with `jaxlib-bin` fixed above, I cannot build `jax` unless all the tests are disabled. It does not seem to affect the actual usage of `jax` because the test failure is specifically about not finding GPU-version of `jaxlib` during test. This should be fixable but I am not sure how at this moment.
2. Ideally we want to be able to use `jaxlib` instead of `jaxlib-bin` to have more flexibility. The current build of `jaxlibWithCuda` seems to produce a library that does not have CUDA support. This remains a mystery and needs further investigation.
