From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Fri, 27 Jun 2025 16:07:23 +0000
Message-ID: <419750.c3013565997@nixpkgs.nixlore.dev>
In-Reply-To: <419750@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#issuecomment-3013565997
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the great work! I just have a few nits.
> 
> BTW, it looks like I still have a lot to learn about CUDA in Nix. Are there any good resources or documentation you’d recommend?

Unfortunately, not really :(

Lack of documentation has long been one of the pain points facing the CUDA packaging in Nixpkgs. Most of what I (and I assume the other CUDA maintainers) know about the packaging comes from a combination of having written it, reviewed it, or read through the implementation while trying to debug it.

Making matters worse, most of the larger projects (OpenCV, PyTorch, ONNX, etc.) are far off and away from the packaging happy path because they involve multiple languages, build systems, and wrappers around those build systems (e.g., Bash build scripts which wrap Python build scripts which wrap CMake).

Most recently, @SomeoneSerge and myself have been trying to rewrite the way the package set is created and updated to make it more maintainable, as well as more extensible for out-of-tree users. I've also been focusing on cleaning up the re-packaging of NVIDIA's binary archives and the setup hooks which underpin most of our package discovery and propagation. As part of that work, I've been trying to write documentation (https://github.com/ConnorBaker/cuda-packages/tree/main/pkgs/development/cuda-modules and https://github.com/ConnorBaker/cuda-packages/blob/main/doc/language-frameworks/cuda.section.md) but it's exhausting, regularly a very low priority, and hard to keep up to date or accurate (for example, most of what's there now is incorrect with respect to what exist in the repo, much less what exists here in Nixpkgs).

All that said, we'd love to have more people involved with Nixpkgs and CUDA -- please feel free to join us in the CUDA matrix channel: https://matrix.to/#/#cuda:nixos.org
