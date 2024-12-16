From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numba: no cuda support detected?
Date: Mon, 16 Dec 2024 19:44:19 +0000
Message-ID: <365262.c2546553416@nixpkgs.nixlore.dev>
In-Reply-To: <365262@nixpkgs.nixlore.dev>
References: <365262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365262#issuecomment-2546553416
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further troubleshooting and I am maybe onto something...
There was a [similar issue](https://github.com/numba/numba/issues/9216) on numbas issue tracker, and it was recommended to run `python -c "from numba import cuda; cuda.cudadrv.libs.test()"`. The output on my NixOS system is:
```log
Finding driver from candidates:
        libcuda.so
        libcuda.so.1
        /run/opengl-driver/lib/libcuda.so
        /run/opengl-driver/lib/libcuda.so.1
        /usr/lib/libcuda.so
        /usr/lib/libcuda.so.1
        /usr/lib64/libcuda.so
        /usr/lib64/libcuda.so.1
Using loader <class 'ctypes.CDLL'>
        Trying to load driver...        ok
                Loaded from libcuda.so.1
        Mapped libcuda.so paths:
                /nix/store/9xyylgpsldqfbx7abjyvz42amharnm3d-nvidia-x11-565.77-6.6.64/lib/libcuda.so.565.77
Finding nvvm from Nix store
        Located at libnvvm.so
        Trying to open library...       ERROR: failed to open nvvm:
libnvvm.so: cannot open shared object file: No such file or directory
Finding nvrtc from Nix store
        Located at libnvrtc.so
        Trying to open library...       ERROR: failed to open nvrtc:
libnvrtc.so: cannot open shared object file: No such file or directory
Finding cudart from Nix store
        Located at libcudart.so
        Trying to open library...       ERROR: failed to open cudart:
libcudart.so: cannot open shared object file: No such file or directory
Finding cudadevrt from <unknown>
        Located at libcudadevrt.a
        Checking library...     ERROR: failed to find cudadevrt:
libcudadevrt.a not found
Finding libdevice from Nix store
        Located at /nix/store/3v3r8yyfrpjkwb3mzpwvz77ybpsp7wgp-cuda_nvcc-12.4.99/nvvm/libdevice/libdevice.10.bc
        Checking library...     ok
```
If I run the same command on Ubuntu, where everything is detected correctly, I get the following output:
```log
Finding driver from candidates:
        libcuda.so
        libcuda.so.1
        /usr/lib/libcuda.so
        /usr/lib/libcuda.so.1
        /usr/lib64/libcuda.so
        /usr/lib64/libcuda.so.1
Using loader <class 'ctypes.CDLL'>
        Trying to load driver...        ok
                Loaded from libcuda.so
        Mapped libcuda.so paths:
                /usr/lib/x86_64-linux-gnu/libcuda.so.550.127.05
Finding nvvm from System
        Located at /usr/local/cuda/nvvm/lib64/libnvvm.so.4.0.0
        Trying to open library...       ok
Finding nvrtc from System
        Located at /usr/local/cuda/lib64/libnvrtc.so.12.6.85
        Trying to open library...       ok
Finding cudart from System
        Located at /usr/local/cuda/lib64/libcudart.so.12.6.77
        Trying to open library...       ok
Finding cudadevrt from System
        Located at /usr/local/cuda/lib64/libcudadevrt.a
        Checking library...     ok
Finding libdevice from System
        Located at /usr/local/cuda/nvvm/libdevice/libdevice.10.bc
        Checking library...     ok
```
It seems like libraries found in `/usr/local/cuda/lib64` on ubuntu are not found on NixOS, but they are present on my system, but not in the `lib64` folder, but in `lib`. I guess `numba` is searching in the wrong folder now?
Maybe I could patch `cudatoolkit` to make a symlink of `lib` to `lib64`.

**EDIT**: I just did a small test, and it seems like I am right. If I add the `$CUDA_HOME/lib` folder to `LD_LIBRARY_PATH` it detects all libraries just fine! (except the static one, since it is in its own folder)
