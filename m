From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 18:26:47 +0000
Message-ID: <282184.c1908693598@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1908693598
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one problem though, if I have the following overlay:

```nix
final: prev: {
  cudaPackagesGoogle = prev.cudaPackages_12;
  
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (python-final: python-prev: {
      jax = python-prev.jax.override {
        jaxlib = python-final.jaxlib-bin;
      };
    })
  ];
}
```

`jaxlib` is ok, but `jax` will fail to build because of test failures.

See the log: 
[jax_build_test_failures.txt](https://github.com/NixOS/nixpkgs/files/14042368/jax_build_test_failures.txt)


Note that all the failures seem to be related to:

```console
      if len(platforms) == 1:
        rule = platform_rules.get(platforms[0], default_rule)
        if rule is None:
>         raise NotImplementedError(
            f"MLIR translation rule for primitive '{description}' not "
            f"found for platform {platforms[0]}")
E         NotImplementedError: MLIR translation rule for primitive 'coo_spmv' not found for platform cpu
```

I suspect this is jax tests that should run on CUDA but incorrectly ran on cpu - but I am not sure.
