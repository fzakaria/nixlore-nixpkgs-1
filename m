From: "csernazs" <csernazs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding addOpenGLRunpath for python3Packages.pytorch-bin has no effect
Date: Thu, 25 Jan 2024 20:53:57 +0000
Message-ID: <283851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283851
X-GitHub-Login: csernazs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Given the following nix expression:
```nix
{ python3Packages, addOpenGLRunpath }:
let
    customGLRunpath = addOpenGLRunpath.overrideAttrs (o: { driverLink = "/tmp/foo"; });
in
(python3Packages.pytorch-bin.override { addOpenGLRunpath = customGLRunpath; })
```

This expression overrides the `addOpenGLRunpath` to point to a custom location `/tmp/foo`. When the package is built we can observe that the RUNPATH in the `so` files are still pointing to the default location. One example:

```
$ readelf --dynamic /nix/store/v1ddpi56hmqaa7rwg2z2kvflmyajyyb8-python3.11-torch-2.0.1/lib/python3.11/site-packages/torch/lib/libtorch.so | grep RUNPATH 
 0x000000000000001d (RUNPATH)            Library runpath: [/run/opengl-driver/lib:/nix/store/v1ddpi56hmqaa7rwg2z2kvflmyajyyb8-python3.11-torch-2.0.1/lib/python3.11/site-packages/torch/lib:/nix/store/iyw6mm7a75i49h9szc0m08ynay1p7kka-gcc-12.3.0-libgcc/lib]
```

(spot the `/run/opengl-driver/lib` at the beginning of RUNPATH)

The root cause of the issue is the following.

In pytorch-bin it defines the nativeBuildInputs as the following:
https://github.com/NixOS/nixpkgs/blob/f67b36bad67f1cf683a61cf6ac98e12d3b5a6532/pkgs/development/python-modules/torch/bin.nix#L40-L44

The problem is that `cudaPackages.autoAddOpenGLRunpathHook` has a propagated build input on `addOpenGLRunpath`:(https://github.com/NixOS/nixpkgs/blob/f67b36bad67f1cf683a61cf6ac98e12d3b5a6532/pkgs/development/cuda-modules/setup-hooks/extension.nix#L40-L43

so it leaks in the original implementation of `addOpenGLRunpath`. This then overwrites the bash function exported by `customGLRunpath`  due to the order of the `nativeBuildInputs` above.

When the nativeBuildInputs is updated with a different order it solves the issue:

```
{ python3Packages, addOpenGLRunpath, autoPatchelfHook, cudaPackages }:
let
    customGLRunpath = addOpenGLRunpath.overrideAttrs (o: { driverLink = "/tmp/foo"; });
in
python3Packages.pytorch-bin.overridePythonAttrs (o: {
  nativeBuildInputs = [
    autoPatchelfHook
    cudaPackages.autoAddOpenGLRunpathHook
    customGLRunpath
  ];
})
```

Spot the order change of the `nativeBuildInputs`.

The resulted binary now contains the correct (expected) RUNPATH:
```
$ readelf --dynamic /nix/store/l3hvy9imla66xfnxggkhrl7x5hdg63xr-python3.11-torch-2.0.1/lib/python3.11/site-packages/torch/lib/libtorch.so | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [/tmp/foo/lib:/nix/store/l3hvy9imla66xfnxggkhrl7x5hdg63xr-python3.11-torch-2.0.1/lib/python3.11/site-packages/torch/lib:/nix/store/iyw6mm7a75i49h9szc0m08ynay1p7kka-gcc-12.3.0-libgcc/lib]
```


### Expected behavior

Overriding `addOpenGLRunpath` has the effect on the RUNPATH of the produced libraries.

### Notify maintainers

@junjihashimoto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283851
