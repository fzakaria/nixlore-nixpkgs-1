From: "studer-l" <studer-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: fix build with cudaSupport
Date: Sat, 06 Apr 2024 11:09:06 +0000
Message-ID: <293768.c2041050271@nixpkgs.nixlore.dev>
In-Reply-To: <293768@nixpkgs.nixlore.dev>
References: <293768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293768#issuecomment-2041050271
X-GitHub-Login: studer-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure fixed by this patch is as follows:

```
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3
shrinking /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
shrinking /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_shared.so
shrinking /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
checking for references to /build/ in /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3...
patching script interpreter paths in /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3
stripping (with command strip and flags -S -p) in  /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/d7mr1kgflqqq5g7pd0375yc58qxj14k4-python3.11-onnxruntime-1.16.3-dist
checking for references to /build/ in /nix/store/d7mr1kgflqqq5g7pd0375yc58qxj14k4-python3.11-onnxruntime-1.16.3-dist...
patching script interpreter paths in /nix/store/d7mr1kgflqqq5g7pd0375yc58qxj14k4-python3.11-onnxruntime-1.16.3-dist
Rewriting #!/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11 to #!/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8
wrapping `/nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/bin/onnxruntime_test'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/pdppf0yc59gsy395x3w4viwchk4c7h2i-oneDNN-3.4-dev/lib'),
          PosixPath('/nix/store/fxyys6g5wwlcn6glfd27f1sac9dvkj14-oneDNN-3.4/lib'),
          PosixPath('/nix/store/vw7zbh1m6hjc6c0ink0ggak2vmxrbh8c-re2-2024-03-01-dev/lib'),
          PosixPath('/nix/store/pd328i3rxal7kr0j0sq2kf2hmyk2ss5d-abseil-cpp-20240116.1/lib'),
          PosixPath('/nix/store/d1s8gf8il4fax2p8dzx2g1430wfb1fhl-re2-2024-03-01/lib'),
          PosixPath('/nix/store/awvcyjaixl4hf8ar8r58w906wi1xidrf-protobuf-21.12/lib'),
          PosixPath('/nix/store/3hb0ymwid86ns0vw7xd1rab3hnvkhlfn-abseil-cpp-20210324.2/lib'),
          PosixPath('/nix/store/3jar4zwqm9gfr23z3j1llma38bib8l15-python3.11-coloredlogs-15.0.1/lib'),
          PosixPath('/nix/store/i89g6a6qgf9mcplv94d0bjpznr37jcwb-python3.11-humanfriendly-10.0/lib'),
          PosixPath('/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/lib'),
          PosixPath('/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/lib'),
          PosixPath('/nix/store/x1rqfn240xn6m6p6077gxfqxdxxj1cmc-python3.11-numpy-1.26.4/lib'),
          PosixPath('/nix/store/vy23p29z57xd9r7lmpdqhdbqv8rkvw7n-python3.11-packaging-24.0/lib')],
 'paths': [PosixPath('/nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3'),
           PosixPath('/nix/store/d7mr1kgflqqq5g7pd0375yc58qxj14k4-python3.11-onnxruntime-1.16.3-dist')],
 'recursive': True,
 'runtime_dependencies': []}
searching for dependencies of /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
    libcublasLt.so.12 -> not found!
    libcublas.so.12 -> not found!
    libcudnn.so.8 -> not found!
    libcurand.so.10 -> not found!
    libcufft.so.11 -> not found!
    libcudart.so.12 -> not found!
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_shared.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
    libprotobuf-lite.so.32 -> found: /nix/store/awvcyjaixl4hf8ar8r58w906wi1xidrf-protobuf-21.12/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/awvcyjaixl4hf8ar8r58w906wi1xidrf-protobuf-21.12/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
auto-patchelf: 6 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcublasLt.so.12 wanted by /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
error: auto-patchelf could not satisfy dependency libcublas.so.12 wanted by /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
error: auto-patchelf could not satisfy dependency libcudnn.so.8 wanted by /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
error: auto-patchelf could not satisfy dependency libcurand.so.10 wanted by /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
error: auto-patchelf could not satisfy dependency libcufft.so.11 wanted by /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
error: auto-patchelf could not satisfy dependency libcudart.so.12 wanted by /nix/store/9ykvwk3kj7kiawgrv2ncfwdcbr976lqd-python3.11-onnxruntime-1.16.3/lib/python3.11/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

I did manage to build with your patch applied to fd281bd6b7d3e32ddfa399853946f782553163b5.

Side note: this build requires unreasonable amounts of ram (80 Gb+) because when building `/contrib_ops/cuda` an unbound number of jobs is launched (not respecting whatever limit is passed to `make -j`).
