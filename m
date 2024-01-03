From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jupyter.lib: init
Date: Wed, 03 Jan 2024 23:38:06 +0000
Message-ID: <278315.c1876114075@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315#issuecomment-1876114075
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me try to emphasize a point about the abstraction I was hoping we can arrive at. The idea is to make a `jupyter-kernels` object with keys like `python3` and `ihaskell`. Then you can build things like

```nix
jupyter-kernels.python3.withPackages (ps: [ps.scipy ps.matplotlib]) # ==> yields a kernel.json with this Python environment
jupyter-kernels.ihaskell.withPackages (ps: [ps.aeson]) # ==> yields a kernel.json with this Haskell environment
```

The idea is to make a common `withPackages` abstraction, and not to have a bunch of separate functions like `mkKernelFromHaskellEnv`, `mkKernelFromPythonEnv`, etc. These are fine as internal functions, but should not make up the public API.

These kernels will be a good building block, because then you can assemble a `JUPYTER_PATH` with them and point any Jupyter tool at it. It will make the implementation of `jupyter.withKernels (kernels: [...])` easy. 

(As well as `jupyter-console.withKernel (kernels: ...)`. While we're at it I think we should add `jupyter-notebook.withKernels`, and maybe a separate alias `jupyter-lab.withKernels` as well.)
