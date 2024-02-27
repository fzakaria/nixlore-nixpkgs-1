From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia.withPackages fails to build with Knockout.jl
Date: Tue, 27 Feb 2024 04:55:09 +0000
Message-ID: <291103.c1965784473@nixpkgs.nixlore.dev>
In-Reply-To: <291103@nixpkgs.nixlore.dev>
References: <291103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291103#issuecomment-1965784473
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

The issue seems to be that `Knockout.jl` uses a `build.jl` script which tries to make network calls during the build:

https://github.com/JuliaGizmos/Knockout.jl/blob/1a21c199b1cb90aef6400d9230001fbdaef8dd88/deps/build.jl#L7

This package is evidently a few years old and hasn't been updated to use Julia's [Artifacts](https://pkgdocs.julialang.org/v1/artifacts/) system, which is what `julia.withPackages` integrates with. A package that wants to do network calls during its build is kind of incompatible with the Nix way of doing things.

I think the best solution would be a PR to update `Knockout.jl` upstream to obtain its JS files as artifacts.
