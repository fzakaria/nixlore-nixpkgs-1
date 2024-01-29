From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.jaxlib-bin` does not work with `cudaSupport` due to CUDA version mismatch
Date: Mon, 29 Jan 2024 23:12:34 +0000
Message-ID: <284861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284861
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The jaxlib-bin derivation is pulling CUDA 12 wheels, but `cudaPackagesGoogle` is currently set to `cudaPackages_11`. This leads to dlopen failures when using jaxlib-bin with cudaSupport.

### Steps to reproduce
```
[nix-shell:~]$ LD_DEBUG=libs TF_CPP_MIN_LOG_LEVEL=0 nixglhost -- python -c "import jax; jax.devices()" 2>&1 | grep "find library"
     10888:	find library=libpython3.11.so.1.0 [0]; searching
     10888:	find library=libdl.so.2 [0]; searching
     10888:	find library=libm.so.6 [0]; searching
     10888:	find library=libgcc_s.so.1 [0]; searching
     10888:	find library=libc.so.6 [0]; searching
     10888:	find library=libcrypto.so.3 [0]; searching
     10888:	find library=libpthread.so.0 [0]; searching
     10888:	find library=libz.so.1 [0]; searching
     10888:	find library=libbz2.so.1 [0]; searching
     10888:	find library=liblzma.so.5 [0]; searching
     10888:	find library=libpython3.11.so.1.0 [0]; searching
     10888:	find library=libdl.so.2 [0]; searching
     10888:	find library=libm.so.6 [0]; searching
     10888:	find library=libgcc_s.so.1 [0]; searching
     10888:	find library=libc.so.6 [0]; searching
     10888:	find library=librt.so.1 [0]; searching
     10888:	find library=libstdc++.so.6 [0]; searching
     10888:	find library=libz.so.1 [0]; searching
     10888:	find library=libblas.so.3 [0]; searching
     10888:	find library=libpthread.so.0 [0]; searching
     10888:	find library=libgfortran.so.5 [0]; searching
     10888:	find library=libgomp.so.1 [0]; searching
     10888:	find library=libffi.so.8 [0]; searching
     10888:	find library=libcrypto.so.3 [0]; searching
     10888:	find library=libcudart.so.12 [0]; searching
     10888:	find library=libjaxlib_mlir_capi.so [0]; searching
     10888:	find library=libcudart.so.12 [0]; searching
     10888:	find library=libcudart.so.12 [0]; searching
     10888:	find library=libssl.so.3 [0]; searching
     10888:	find library=libbz2.so.1 [0]; searching
     10888:	find library=liblzma.so.5 [0]; searching
     10888:	find library=libcudart.so.12 [0]; searching
     10888:	find library=libtpu.so [0]; searching
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-1018-aws, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/j8han9cf3g8vba52yhiklaa6a500pcbv-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284861
