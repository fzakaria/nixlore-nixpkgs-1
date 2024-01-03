From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jupyter.lib: init
Date: Wed, 03 Jan 2024 23:28:31 +0000
Message-ID: <278315.r1803216801@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315#pullrequestreview-1803216801
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for getting started on this!

General impression: I'd be happier with this if the API looked more like the one we discussed in #269331. Not sure how you're planning to evolve this though. At the moment, it seems to have roughly the same warts as the current system, where you have to make a `definitions` object and pass it to a Jupyter function. Not as ergonomic as the proposed API IMO.

I think what we want to do here is maintain backwards compatibility with the old way of doing things, i.e. `jupyter.override { definitions = ...; }`. But now we add the new API, `jupyter.withKernels (kernels: [...])`.

A few other random comments:

* As regards IHaskell specifically, I came up with nice flake support for GHC 9.0 through 9.8. The maintainer of IHaskell didn't want to keep them all in the main repo, but they're available [here](https://github.com/codedownio/IHaskell/blob/master/flake.nix). I think it might make sense to pull these in to Nixpkgs with `builtins.getFlake`. We can even put kernelspecs over there and expose them in the flake, and then they can get tested in the other repo's CI. And they will have the logo images and stuff.
* I'm not sure about the change to rename `jupyter-all`--it seems like an unrelated change to discuss in its own PR. I actually think `jupyter-all` is still useful to users as a top-level attribute, while `jupyterLib` is actually not (assuming we move towards the new API like I'm suggesting).
