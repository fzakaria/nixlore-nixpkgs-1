From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Tue, 23 Jul 2024 06:39:38 +0000
Message-ID: <328980.c2244368644@nixpkgs.nixlore.dev>
In-Reply-To: <328980@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#issuecomment-2244368644
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you say "building the package from source", are you referring to the R package `torch` or the C binaries `libtorch` and `liblantern`? They are separate build processes. Building the R package is trivial, and downloading the precompiled R package doesn't actually also download the C binaries as part of the R package binary. If you look at the R source code in `torch`, you will find that the C binaries or source are downloaded by the R package either during the installation step or after the first run.

Yes, but that is not the case with the prebuilt binaries: https://torch.mlverse.org/docs/articles/installation#pre-built

After installing this precompiled binary of the R package that bundles all that’s required for runtime, loading torch doesn’t prompt the user to download additional stuff and I ran some of the examples in the documentation and everything works out of the box, at least for the CPU version. I didn’t test the GPU version.

> Please compare the code between this PR and #273536. Also have a look at my other attempts to make later versions of `torch` work on NixOS at https://github.com/PhDyellow/nixpkgs/tree/r-torch-master and https://github.com/PhDyellow/nixpkgs/tree/r-torch-master-12. I had a major project that benefited massively from GPU acceleration, so I took the time to get it working, so my fork of nixpkgs has a functioning `torch` package that uses a GPU. The hard part is getting all the cuda libraries lining up with the `liblantern` and `libtorch` binaries and making sure the precompiled binaries are searching in the right places.
> 
> I could not successfully build the GPU-capable C binaries from source, but I eventually managed to get the GPU-capable pre-compiled binaries to work, following the example of libtorch-bin. For non-NixOS systems, you also need https://github.com/numtide/nix-gl-host.

But aren’t you essentially rebuilding the binary torch package as provided here: https://torch.mlverse.org/docs/articles/installation#pre-built 
with these steps? Couldn’t we re-use the precompiled gpu-capable binary of the R torch package as well?

Thanks for taking the time to provide your input!
