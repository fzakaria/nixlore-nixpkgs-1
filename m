From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages: introduce cudaLib and switch from backendStdenv to cudaStdenv
Date: Mon, 12 May 2025 15:57:14 +0000
Message-ID: <405751.c2873130674@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751#issuecomment-2873130674
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. IMO we should reserve the name `cudaStdenv` for when it's actually sufficient to build a package with CUDA support. The reason `backendStdenv` was not named that is because it isn't a "cuda stdenv". Let's brainstorm what's missing: having to _simultaneously_ add nvcc and cudart (and the custom stdenv) is one part of the puzzle
2. I think we should make as many of the helpers we have "private" as we can: this applies to most of the content of `cudaFlags` (`flags`? let's delete one of these too) and I think should apply to `cudaLib`. By "making private" I mean changing the names to begin with `__` and documenting them as private (subject to change, including in a backport) in the manual. EDIT: I see now you're not introducing it into the attribute tree yet, so it's not a concern I suppose?
