From: "karb94" <karb94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.3 -> 2.1.4
Date: Thu, 06 Mar 2025 12:31:04 +0000
Message-ID: <386437.c2703716200@nixpkgs.nixlore.dev>
In-Reply-To: <386437@nixpkgs.nixlore.dev>
References: <386437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386437#issuecomment-2703716200
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigating how the python package looks for the `libxgboost.so` library I'm convinced the python package was using the correct library even though a new library was compiled by the python package because it couldn't find our compiled library at build time (but we patched a file so that it could find it at runtime).

I made two changes to make the build cleaner and less wasteful:
1. The library (`libxgboost.so`) is exposed to the python package build so that the build [is aware of it](https://github.com/dmlc/xgboost/blob/62e7923619352c4079b24303b367134486b1c84f/python-package/packager/nativelib.py#L159) and doesn't compile the library from scratch.
2. The python package build [makes a copy of the library](https://github.com/dmlc/xgboost/blob/62e7923619352c4079b24303b367134486b1c84f/python-package/packager/pep517.py#L84) instead of symlinking it which is wasteful since `xgboost` is a runtime dependency of the python package anyways. Therefore, I replace the copy with a symlink to the original after the installation phase. This has the added benefit that it's easier to track what library the python package is using.

With this changes I am convinced that the python package is indeed using our compiled library. However, I still get the following warnings when compiling `xgboost` with `cudaSupport = true`:
```
/nix/store/2m93c7brq0hsrvbydffhw6n6z7mz2y8c-python3-3.12.9-env/lib/python3.12/site-packages/xgboost/core.py:158: UserWarning: [12:10:50] WARNING: /build/source/src/context.cc:43: No visible GPU is found, setting device to CPU.
  warnings.warn(smsg, UserWarning)
/nix/store/2m93c7brq0hsrvbydffhw6n6z7mz2y8c-python3-3.12.9-env/lib/python3.12/site-packages/xgboost/core.py:158: UserWarning: [12:10:50] WARNING: /build/source/src/context.cc:196: XGBoost is not compiled with CUDA support.
  warnings.warn(smsg, UserWarning)
```
I may be seeing the `XGBoost is not compiled with CUDA support.` warning just because I don't have an Nvidia GPU though. The build logs confirm that the library is indeed being compiled with CUDA. **Can someone with an Nvidia GPU test the CUDA support?** Here's a `flake.nix` you can use for testing:
```nix
{
  inputs.nixpkgs.url = "github:karb94/nixpkgs/xgboost";
  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        system = system;
        config.allowUnfree = true;
        config.cudaSupport = true;
      };
      python = pkgs.python312.withPackages (p: [ p.xgboost ]);
    in
    {
      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = [ python ];
      };
    };
}
```
CUDA example from the [official documentation](https://xgboost.readthedocs.io/en/latest/gpu/index.html#id1):
```python
import xgboost
import numpy as np

X = np.array([
    [1, 2],
    [3, 4]
])
y = np.array([7, 8])
params = dict()
params["device"] = "cuda"
params["tree_method"] = "hist"
Xy = xgboost.QuantileDMatrix(X, y)
xgboost.train(params, Xy)
```
