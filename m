From: "jeremygrant" <jeremygrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpuctypes: init at unstable-2023-11-26
Date: Sat, 13 Jan 2024 22:41:10 +0000
Message-ID: <278187.rc1451616366@nixpkgs.nixlore.dev>
In-Reply-To: <278187.rc1451434536@nixpkgs.nixlore.dev>
References: <278187@nixpkgs.nixlore.dev> <278187.rc1451434536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278187#discussion_r1451616366
X-GitHub-Login: jeremygrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix

Adding this to a hacked up nixified version of tinygrad allows me to run on my gpu
```nix
(lib.optionalString cudaSupport ''
substituteInPlace gpuctypes/cuda.py --replace "ctypes.util.find_library('cuda')" "\"${addDriverRunpath.driverLink}/lib/libcuda.so\""
substituteInPlace gpuctypes/cuda.py --replace "ctypes.util.find_library('nvrtc')" "\"${cudaPackages.cuda_nvrtc}/lib/libnvrtc.so\""
'');
```
I haven't tested it too hard, but the following works as expected
```bash
CUDA=1 DEBUG=4 python3 -c "import tinygrad; print(tinygrad.Tensor([1,3,-5]).dot(tinygrad.Tensor([4,-2,-1])).realize().numpy())"
```
```
*** CUDA       1 copy        3,    CUDA <- CPU         arg   2 mem  0.00 GB tm     86.45us/     0.09ms (    0.00 GFLOPS,    0.00 GB/s)
*** CUDA       2 copy        3,    CUDA <- CPU         arg   2 mem  0.00 GB tm     26.82us/     0.11ms (    0.00 GFLOPS,    0.00 GB/s)
  0 ━┳ STORE MemBuffer(idx=0, dtype=dtypes.int, st=ShapeTracker(views=(View(shape=(1,), strides=(0,), offset=0, mask=None, contiguous=True),)))
  1  ┗━┳ SUM (1,)
  2    ┗━┳ MUL
  3      ┣━━ LOAD MemBuffer(idx=1, dtype=dtypes.int, st=ShapeTracker(views=(View(shape=(3,), strides=(1,), offset=0, mask=None, contiguous=True),)))
  4      ┗━━ LOAD MemBuffer(idx=2, dtype=dtypes.int, st=ShapeTracker(views=(View(shape=(3,), strides=(1,), offset=0, mask=None, contiguous=True),)))
#define INFINITY (__int_as_float(0x7f800000))
#define NAN (__int_as_float(0x7fffffff))
extern "C" __global__ void r_3(int* data0, const int* data1, const int* data2) {
  int acc0 = 0;
  int val0 = data1[0];
  int val1 = data1[1];
  int val2 = data1[2];
  int val3 = data2[0];
  int val4 = data2[1];
  int val5 = data2[2];
  float alu0 = (((float)(val2)*(float)(val5))+(((float)(val1)*(float)(val4))+(((float)(val0)*(float)(val3))+(float)(acc0))));
  acc0 = (int)(alu0);
  data0[0] = acc0;
}
*** CUDA       3 r_3                                   arg   3 mem  0.00 GB tm     17.60us/     0.13ms (    0.00 GFLOPS,    0.00 GB/s)
*** CPU        4 copy        1,     CPU <- CUDA        arg   2 mem  0.00 GB tm     36.58us/     0.17ms (    0.00 GFLOPS,    0.00 GB/s)
3
avg:     0.00 GFLOPS     0.00 GB/s           total:     4 kernels     0.00 GOPS     0.00 GB     0.17 ms
```
