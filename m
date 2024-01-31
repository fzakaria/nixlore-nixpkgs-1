From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Wed, 31 Jan 2024 12:15:31 +0000
Message-ID: <285249.c1918992135@nixpkgs.nixlore.dev>
In-Reply-To: <285249@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#issuecomment-1918992135
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with
```
* Building wheel...
Building wheel torch-2.2.0
-- Building version 2.2.0
cmake --build . --target install --config Release -- -j 48
[3/4] Generating ATen sourcesns_yaml
[545/6025] Generating src/x86_64-fma/2d-fourier-8x8.py.omicrokernels-all.dir/src/f32-vbinary/gen/f32-vmaxc-scalar-x2.c.o.otor.cc.oar-rr2-p5-x4.c.o.oK.o
FAILED: confu-deps/NNPACK/src/x86_64-fma/2d-fourier-8x8.py.o /build/source/build/confu-deps/NNPACK/src/x86_64-fma/2d-fourier-8x8.py.o 
cd /build/source/build/confu-deps/NNPACK && PYTHONPATH=/build/source/build/confu-srcs/six:/build/source/third_party/python-peachpy /nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python>
Traceback (most recent call last):
  File "<frozen runpy>", line 189, in _run_module_as_main
  File "<frozen runpy>", line 112, in _get_module_details
  File "/build/source/third_party/python-peachpy/peachpy/__init__.py", line 39, in <module>
    from peachpy.literal import Constant
  File "/build/source/third_party/python-peachpy/peachpy/literal.py", line 1, in <module>
    import six
ModuleNotFoundError: No module named 'six'
[592/6025] Building CXX object third_party/protobuf/cmake/CMakeFiles/libprotobuf.dir/__/src/google/protobuf/descriptor.cc.oator.cc.o[Kc.oc.o
ninja: build stopped: subcommand failed.
```
Although, `six` is indeed in the `propagatedBuildInputs`.
