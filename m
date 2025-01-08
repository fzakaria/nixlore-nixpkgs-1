From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Wed, 08 Jan 2025 00:03:33 +0000
Message-ID: <360893.c2576451329@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2576451329
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if I remember correctly — not passing ACPP_TARGETS should make it use the generic workflow (which you talk about in one of the comments), which in turn would only be able to discover the cpu and then run the omp backend. Then the test would at least show that the compiler and generic/omp workflow are working in a simple situation.

If the generic JIT compiler is enabled in the AdaptiveCpp build, then it will indeed default to that for an empty `ACPP_TARGETS`. Testing `generic` with CUDA or ROCm requires having NVIDIA/AMD GPUs available.

As you say `generic`+`omp` can always be tested. Additionally, `generic` + OpenCL backend can be tested if you install an OpenCL implementation for CPU (e.g. Intel OpenCL CPU runtime). We test both in CI (plus with GPUs in our self-hosted CI).

>  not passing ACPP_TARGETS  [...] would only be able to discover the cpu and then run the omp backend.

Note that device discovery is independent from `ACPP_TARGETS`. Device discovery (which devices the runtime sees) only depends on which backends are enabled when building AdaptiveCpp and on what is available in the system. If you use `generic`, then you will be able to run kernels on all devices that you can see.
