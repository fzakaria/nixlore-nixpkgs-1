From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jupyter.lib: init
Date: Sat, 06 Jan 2024 01:19:12 +0000
Message-ID: <278315.c1879478934@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315#issuecomment-1879478934
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't want to change this without knowing first if "definition" was an official jupyter semantic ?

It is not.

> how do you change the other parameters of the kernel.json ? like the "displayName".

Those parameters would rarely change I think. I'd suggest designing it so it can be overridden, i.e.

```nix
(jupyter-kernels.python3.withPackages (ps: [...])).override { displayName = "foo"; }
```

and/or

```nix
(jupyter-kernels.python3.override { displayName = "foo"; }).withPackages (ps: [...])
```

> how do you select the python version ? like python310 instead of python311 ?

I'd suggesting just providing `jupyter-kernels.python310` and `jupyter-kernels.python311` (and any other current Python versions in Nixpkgs) for users who want to pick the version. That way we can also run tests that these versions work with the kernel (which is not guaranteed in my experience).

> there should be a getResourceGroup function, with which you can use the manually created group without having to manage it with pulumi.

You've lost me here. Are these comments meant for a different thread?

> We might need a more evolved wrapper to pass jupyter options too, like the ones in the nixos module: jupyter config, port to listen to, password, arbitrary config etc.

Those sorts of config are properties of the specific Jupyter tool you're using. To me, configuring those is an orthogonal concern. However, I do think we should make it clear which tool you're using. Probably by having `jupyter-lab.withKernels` and `jupyter-notebook.withKernels`, not just "`jupyter.withKernels`".
