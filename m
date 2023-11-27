From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: jupyter doc & API discussion
Date: Mon, 27 Nov 2023 23:26:35 +0000
Message-ID: <269331.c1828797237@nixpkgs.nixlore.dev>
In-Reply-To: <269331@nixpkgs.nixlore.dev>
References: <269331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269331#issuecomment-1828797237
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't think you should be running into this much trouble making an environment. If you look at the `jupyter-all` derivation, you can see how this is intended to work at present:

```nix
  jupyter-all = jupyter.override {
    definitions = {
      clojure = clojupyter.definition;
      octave = octave-kernel.definition;
      # wolfram = wolfram-for-jupyter-kernel.definition; # unfree
    };
  };
```

Now, there's a bit of a wrinkle where you're trying to add additional packages to your Python environment. My instinct would be to handle this as part of the Python kernel definition.

My general plan for this stuff has been as follows:

* Move all scattered kernels currently in Nixpkgs into `pkgs/applications/editors/jupyter-kernels`. This would include the `ipython` kernel.
* Create `pkgs/applications/editors/jupyter-kernels/default.nix`, containing a map of all kernel names => kernel definitions. Expose this in `all-packages.nix` as `jupyter-kernels`.
* Firm up an API, which could perhaps look like this: `jupyter.withKernels (ks: [ks.python ks.haskell ks.octave])`. And similarly `jupyter-console.withKernel`, to which you can pass `jupyter-kernels.whatever`.
* Add documentation etc.
* Tackle further challenges like defining packages for kernels. You could imagine it looking like this:

```nix
# Jupyter lab with two kernels, each with custom packages
jupyter-lab.withKernels (kernels: [
  kernels.python.withPackages (ps: [ps.matplotlib ps.scipy])
  kernels.haskell.withPackages (ps: [ps.aeson])
])

# Jupyter console with kernel with custom packages
jupyter-console.withKernel jupyter-kernels.python.withPackages (ps: [ps.matplotlib ps.scipy])
```
