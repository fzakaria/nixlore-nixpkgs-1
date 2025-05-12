From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages: introduce cudaLib and switch from backendStdenv to cudaStdenv
Date: Mon, 12 May 2025 17:17:37 +0000
Message-ID: <405751.c2873358480@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751#issuecomment-2873358480
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > single underscore

Seems like you're right.

 > tree-wide cudaFlags -> flags

Separate PR to avoid extra yak-shaving?

 > I think that will be a longer series of discussions

Safe to assume so :+1:

 > expose ... minimal functionality to ... create, modify, or extend
CUDA package sets

I didn't comment on this part - exactly my concern right now too! The
artifact I was hoping to introduce at the top-level is something like a
"cuda (metadata) database", which could be re-instatiated with a
different set of manifests, and a function approx. of the form `DB ->
VersionConstraints -> List Extension -> CudaPackageSet`

On 12/05/2025 17.07, Connor Baker wrote:
> ConnorBaker left a comment (NixOS/nixpkgs#405751)
>
> Excellent points!
>
> In terms of moving this PR forward, is it acceptable to you if:
>
> 1. I keep the name of `backendStdenv` instead of renaming it to `cudaStdenv` (all the additional attributes would remain as needed for further refactors)
> 2. I update the names and documentation of the functions in `cudaLib.utils` to indicate there are no stability guarantees (I'm thinking a single underscore, as double-underscore seems to be mostly used by Nix)
> 3. I do a tree-wide refactor to remove `cudaFlags` and replace it with `flags`
>
> I want to have a further discussion with you about the implementation of a `cudaStdenv` with the properties you've outlined above, but I think that will be a longer series of discussions and I don't want to hold up landing fixes for package set leakage and introduction of `pkgsCuda`.
>
--
SomeoneSerge <https://someonex.net>
