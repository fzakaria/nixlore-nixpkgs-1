From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia `withPackages` fails with packages outside of registry
Date: Mon, 29 Jan 2024 22:38:06 +0000
Message-ID: <279853.c1915697677@nixpkgs.nixlore.dev>
In-Reply-To: <279853@nixpkgs.nixlore.dev>
References: <279853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279853#issuecomment-1915697677
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this a little more and I'm currently thinking it may not be necessary to augment the registry.

I think the thing to do is to trace through the [Pkg.jl](https://github.com/JuliaLang/Pkg.jl) source (at the version tags corresponding to the Julia release(s) of interest!) and see what it does when you try to add a git repo package.

It may be that we need to detect when a certain package is not available in the registry, and use that alternate `Pkg.jl` code path. You can see that we had to duplicate some `Pkg.jl` code [here](https://github.com/NixOS/nixpkgs/blob/4299aee00ffcb68ecdc5c9a2befc244a61bec5be/pkgs/development/julia-modules/package-closure.nix#L15), I'm thinking this is where we'll need to add some additional logic.

I haven't had time to get into this yet, but if you want to dig in I'd be happy to assist.
