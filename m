From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl fails to precompile / Graphics wont work
Date: Tue, 06 May 2025 02:03:02 +0000
Message-ID: <350790.c2853056771@nixpkgs.nixlore.dev>
In-Reply-To: <350790@nixpkgs.nixlore.dev>
References: <350790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350790#issuecomment-2853056771
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using a Nixpkgs-provided `libglvnd` is all it takes, I think the solution would be something like this: we modify the following line to put `other_libs` in front of the automatically detected lib dependencies for each Julia artifact:

https://github.com/NixOS/nixpkgs/blob/5a8253c01997d18a5b74f4f087465492d84d1b1c/pkgs/development/julia-modules/python/extract_artifacts.py#L55

Then, you could do something like `julia.withPackages { extraLibs = [libGL]; }` and then that library would take priority in the RPATH for all Julia artifacts.

Since this might cause unexpected effects on packages besides `libglvnd_jll`, we should probably make it more fine-grained by adding an overrides argument similar to `packageOverrides`, such as `packageLibraryOverrides`, where you could express something like this:

```nix
julia.withPackages { packageLibraryOverrides = { libglvnd_jll = [libGL]; } }
```

Once an option like this exists, we could put some commonsense defaults in and then things would work out of the box in Nixpkgs.
