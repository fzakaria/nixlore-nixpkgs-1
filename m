From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmpi: cuda-aware MPI not working
Date: Mon, 07 Jul 2025 09:19:10 +0000
Message-ID: <423154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423154
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When I try to use cuda-aware MPI with mpi4py, I get a segmentation fault.

### Steps to reproduce

`flake.nix`:
```nix
{
  description = "";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.05";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs-cuda = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
          config.cudaSupport = true;
        };
        py-pkgs-cuda = pkgs-cuda.python3Packages;
      in {
        devShells.default = pkgs-cuda.mkShell {
          buildInputs = (with py-pkgs-cuda; [ venvShellHook cupy mpi4py ])
            ++ (with pkgs-cuda; [
              openmpi
              cudaPackages.cudatoolkit
              cudaPackages.cuda_nvcc
            ]);
          venvDir = ".nix-venv-cuda";
          CUDA_HOME = "${pkgs-cuda.cudaPackages.cudatoolkit}";
          LD_LIBRARY_PATH =
            "${pkgs-cuda.cudaPackages.cudatoolkit.lib}/lib";
          NIX_CFLAGS_COMPILE =
            "-I${pkgs-cuda.cudaPackages.cudatoolkit}/include";

        };
      });
}
```

`reproducer.py`:
```python
import cupy
from mpi4py import MPI

comm = MPI.COMM_WORLD

sendbuf = cupy.arange(10, dtype="i")
recvbuf = cupy.empty_like(sendbuf)
cupy.cuda.get_current_stream().synchronize()
comm.Allreduce(sendbuf, recvbuf)
```

Run:
```sh
nix develop
mpirun -np 2 python3 reproducer.py
```

Another thing I realized:

```sh
ompi_info --parsable | grep mpi_built_with_cuda_support
```
This does not return anything but it should show `mpi_built_with_cuda_support:true`, I belive.

### Expected behaviour

The script shall run through without segmentation faults.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423154
