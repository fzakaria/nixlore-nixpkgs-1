From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Fri, 25 Oct 2024 09:50:24 +0000
Message-ID: <329527.rc1816381899@nixpkgs.nixlore.dev>
In-Reply-To: <329527.rc1815577098@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.rc1815577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1816381899
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix

Yes, unfortunately there are two forks of OpenFOAM.

@gusgibbon You talked about having the two collections of binaries available. Do you mean in the same $PATH? I wouldn't expect it to be a common use case. I mean, you either use one or the other, right?

In my derivation, to get around the fact that OpenFOAM's binaries require that obscure env setup via `etc/bashrc` (if I recall the name correctly), I'm wrapping each one in order for that initialisation to take place transparently. It might not be the best solution, for sure there's a tiny amount of time wasted on every invocation, but in my opinion it provides a "least surprise" effect.

That said, @SomeoneSerge, I just yesterday found out that a dependency's derivation (scotch) has recently been split out into $out and $dev, my derivation still compiles but fails to see it and use it, resulting in a crash at runtime on a subset of binaries. This is due to the rigidness and frankly awkward build system that OpenFOAM implements. I still need to figure out how to fix this.
