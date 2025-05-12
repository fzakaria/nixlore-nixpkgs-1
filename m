From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages: introduce cudaLib and switch from backendStdenv to cudaStdenv
Date: Mon, 12 May 2025 17:06:51 +0000
Message-ID: <405751.c2873332313@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751#issuecomment-2873332313
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent points!

In terms of moving this PR forward, is it acceptable to you if:

1. I keep the name of `backendStdenv` instead of renaming it to `cudaStdenv` (all the additional attributes would remain as needed for further refactors)
2. I update the names and documentation of the functions in `cudaLib.utils` to indicate there are no stability guarantees (I'm thinking a single underscore, as double-underscore seems to be mostly used by Nix)
3. I do a tree-wide refactor to remove `cudaFlags` and replace it with `flags`

I want to have a further discussion with you about the implementation of a `cudaStdenv` with the properties you've outlined above, but I think that will be a longer series of discussions and I don't want to hold up landing fixes for package set leakage and introduction of `pkgsCuda`.
