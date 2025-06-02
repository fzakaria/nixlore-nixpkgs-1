From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pythonPackages.unsloth
Date: Mon, 02 Jun 2025 07:25:12 +0000
Message-ID: <388729.c2929192569@nixpkgs.nixlore.dev>
In-Reply-To: <388729@nixpkgs.nixlore.dev>
References: <388729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388729#issuecomment-2929192569
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @blargg,

The system where I compile this has 92 GB of memory, which is apparently enough for compiling `magma` and the other NVIDIA dependencies whose compilation takes a lot of memory.

I recommend limiting the number of cores compiling in parallel using the [--cores](https://nix.dev/manual/nix/2.29/command-ref/nix-build.html#opt-cores) and [--max-jobs](https://nix.dev/manual/nix/2.29/command-ref/nix-build.html#opt-max-jobs) options of Nix. I have to use this on my laptop (32 GB of memory), else that system also runs out of memory.

Regarding CUDA, as you can read in [the Unsloth Requirements docs](https://docs.unsloth.ai/get-started/beginner-start-here/unsloth-requirements), Unsloth currently only supports NVIDIA GPUs.

You may also try using the branch in this open PR for a newer version of Unsloth: https://github.com/NixOS/nixpkgs/pull/407424
