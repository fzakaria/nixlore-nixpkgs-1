From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Tue, 23 Jul 2024 06:16:08 +0000
Message-ID: <328980.c2244337346@nixpkgs.nixlore.dev>
In-Reply-To: <328980@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#issuecomment-2244337346
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you say "building the package from source", are you referring to the R package `torch` or the C binaries `libtorch` and `liblantern`? They are separate build processes. Building the R package is trivial, and downloading the precompiled R package doesn't actually also download the C binaries as part of the R package binary. If you look at the R source code in `torch`, you will find that the C binaries or source are downloaded by the R package either during the installation step or after the first run.

Please compare the code between this PR and #273536. Also have a look at my other attempts to make later versions of `torch` work on NixOS at https://github.com/PhDyellow/nixpkgs/tree/r-torch-master and https://github.com/PhDyellow/nixpkgs/tree/r-torch-master-12. I had a major project that benefited massively from GPU acceleration, so I took the time to get it working, so my fork of nixpkgs has a functioning `torch` package that uses a GPU. The hard part is getting all the cuda libraries lining up with the `liblantern` and `libtorch` binaries and making sure the precompiled binaries are searching in the right places.

I could not successfully build the GPU-capable C binaries from source, but I eventually managed to get the GPU-capable pre-compiled binaries to work, following the example of libtorch-bin. For non-NixOS systems, you also need https://github.com/numtide/nix-gl-host.

I felt the code I have written in #273536 is very much a hack, and was not ready to push the code to nixpkgs without a few more people looking over it to make improvements. No-one commented on the draft PR until now.

You shouldn't need a separate `torch-gpu` package, as it falls back to CPU-only by default, and nixpkgs already has flags for enabling CUDA, which we can examine to give the correct version of `torch`. Moving forward, I suggest taking #273536, or making a new PR from one of my newer branches, and giving it a proper test and code review. It will save you a few weeks of work unless you are already a Nix CUDA master.

Apologies if something is unclear, I don't have a lot of time at the moment to proofread, but happy to answer questions when I am able to get around to it.
