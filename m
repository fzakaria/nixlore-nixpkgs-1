From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jupyter.lib: init
Date: Fri, 05 Jan 2024 17:09:12 +0000
Message-ID: <278315.c1878997036@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315#issuecomment-1878997036
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@thomasjm I've invited you to https://matrix.to/#/#jupyter:nixos.org , I think it will be easier to discuss the API details there. Let us know if that works with you.

I had in mind two ways to approach the API:
1. you pass on definitions everywhere.
2. you build a kernel derivation (jupyter-kernel) and pass it on to the API

This PR sticks to 1. because it's the current paradigm.

> At the moment, it seems to have roughly the same warts as the current system, where you have to make a definitions object and pass it to a Jupyter function

I didn't want to change this without knowing first if "definition" was an official jupyter semantic ? If not we could change it, I have no idea.

I have questions about `jupyter-kernels.python3.withPackages (ps: [ps.scipy ps.matplotlib])`:
- how do you change the other parameters of the kernel.json ? like the "displayName". Does it return a derivation or an attrset like this PR's mkKernelFromHaskellEnv ?
- how do you select the python version ? like python310 instead of python311 ?
scoping the kernel creation function by language instead of a function suffix might be easier to remember. haskell.mkKernel (in current PR) instead of mkKernelFromHaskellEnv

to provide jupyter frontends, we could reuse the traditional nixpkgs system:
`wrapJupyter <frontend> <kernels>`
such this would wrap the frontend bin/ executables with JUPYTER_PATH.
<frontend> could be jupyter-console/jupyter-notebook.

> I think it might make sense to pull these in to Nixpkgs with builtins.getFlake

builtins.getFlake is experimental so we can't use it but that's a detail. FYI: I have the merge rights on ihaskell (because I created the first flake IIRC, thanks for your latest update).

> I'm not sure about the change to rename jupyter-all--it seems like an unrelated change to discuss in its own PR. I actually think jupyter-all is still useful to users as a top-level attribute

I disagree, it's a completely arbitrary confusing package. One would think  it contains all kernels (which could make sense, but hard to maintain) but it just contain 2, and not the most popular if i may say so.
Like jupyter-console. One would think it's the python3Packages.jupyter-console but it's not, it's an attrset equivalent to a jupyter nix library (aka jupyterLib).
jupyter-kernels is also a jupyter library. What I like about "jupyterLib" is that it's clearer it is not a derivation but a set of nix functions. I am fine with sticking to jupyter-kernels though.

there should be a getResourceGroup function, with which you can use the manually created group without having to manage it with pulumi.
afaik there are 3 ways pulumi can use resources:

    creates them, and so manages them (pulumi destroy deletes them)
    one time import, but then pulumi manages them (pulumi destroy deletes them)
    get* function, which just queries it's properties, and can be used as parameters/arguments creating other resources (pulumi destroy doesn't delete them)

I like `jupyter.withKernels (kernels: [...])`. We might need a more evolved wrapper to pass jupyter options too, like the ones in the nixos module: jupyter config, port to listen to, password, arbitrary config etc.
