From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: do not leak cc.lib
Date: Sat, 10 Aug 2024 01:25:19 +0000
Message-ID: <333575.c2278925778@nixpkgs.nixlore.dev>
In-Reply-To: <333575@nixpkgs.nixlore.dev>
References: <333575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333575#issuecomment-2278925778
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with [test-pr.nix](https://gist.github.com/SomeoneSerge/145b4dd0ecf0b8636b95b93e766dedbc) and [config.nix](https://gist.github.com/SomeoneSerge/00d3e770d378c6132a61922077c29409):
```console
❯ nix-build test-pr.nix --arg config "import $HOME/.config/nixpkgs/config.nix" -A torch
❯ nix-store --query --requisites result/ | grep gcc
/nix/store/19n33x58jgv6jcqfnm7xna8smmcz47l2-gcc-13.3.0-libgcc
/nix/store/5k2fkrnnp9w7kjvf7s0ancb5rlnml100-xgcc-13.3.0-libgcc
/nix/store/pd8xxiyn2xi21fgg9qm7r0qghsk8715k-gcc-13.3.0-libgcc
/nix/store/bn7pnigb0f8874m6riiw6dngsmdyic1g-gcc-13.3.0-lib
/nix/store/wqn9w6bb6dxgx2pvpyqpaay1pivfq1m1-gfortran-13.3.0-libgcc
/nix/store/vyj9gwylsbhf73x6dswzjg3srhnfxqnm-gcc-13.3.0-lib
❯ nix-build '<nixpkgs>' --arg config "import $HOME/.config/nixpkgs/config.nix" -A python3Packages.torch
/nix/store/5bzxzhy5djbf86123y2xsymmqpppp3zw-python3.11-torch-2.3.1
❯ nix-store --query --requisites result/ | grep gcc
/nix/store/5k2fkrnnp9w7kjvf7s0ancb5rlnml100-xgcc-13.3.0-libgcc
/nix/store/pd8xxiyn2xi21fgg9qm7r0qghsk8715k-gcc-13.3.0-libgcc
/nix/store/bn7pnigb0f8874m6riiw6dngsmdyic1g-gcc-13.3.0-lib
/nix/store/wqn9w6bb6dxgx2pvpyqpaay1pivfq1m1-gfortran-13.3.0-libgcc
/nix/store/cwvsxmqw1pycrl8x193zkdpj1naxrg4n-gcc-12.3.0-libgcc
/nix/store/kzx58d5pbb78gnv9s4d62f4r46x9waw9-gcc-12.3.0-lib
```
Note how `test-pr.nix` only includes gcc-13, but `<nixpkgs>` results in references both to gcc-12 and gcc-13.

Similarly, ldd for `<nixpkgs>` results in:
```
❯ ldd result/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so 
result/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so: /nix/store/kzx58d5pbb78gnv9s4d62f4r46x9waw9-gcc-12.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.32' not found (required by /home/ss/Sources/nixpkgs/.worktree/libstdcxx-strikes-again/result/lib/python3.11/site-packages/torch/lib/libc10_cuda.so)
result/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so: /nix/store/kzx58d5pbb78gnv9s4d62f4r46x9waw9-gcc-12.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.32' not found (required by /home/ss/Sources/nixpkgs/.worktree/libstdcxx-strikes-again/result/lib/python3.11/site-packages/torch/lib/libc10.so)
result/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so: /nix/store/kzx58d5pbb78gnv9s4d62f4r46x9waw9-gcc-12.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.32' not found (required by /home/ss/Sources/nixpkgs/.worktree/libstdcxx-strikes-again/result/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so)
...
        libstdc++.so.6 => /nix/store/kzx58d5pbb78gnv9s4d62f4r46x9waw9-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007f6c30000000)
...
```
The particular (pytorch) regression can be tested with this snippet: https://gist.github.com/SomeoneSerge/68060df5d5cb55f50d7ae7875bf59972
```console
❯ nom build -f test-torch.nix --arg nixpkgs '<nixpkgs>'
test-torch> building '/nix/store/85q0s981ybm9yvsgmkkwdvjlpkapzlvi-test-torch.drv'
test-torch> Testing nixpkgs=24.11pre-git
test-torch>   stdenv.cc.cc: gcc-13.3.0
test-torch>   backednStdenv.cc.cc: gcc-12.3.0
test-torch> libtorch_cuda.so does not reference stdenv.cc.cc.lib
test-torch> libtorch_cuda.so has old libstdc++ in DT_RUNPATH: /nix/store/kzx58d5pbb78gnv9s4d62f4r46x9waw9-gcc-12.3.0-lib
test-torch> libtorch_cuda.so incorrectly loads backendStdenv.cc.cc.lib
error: builder for '/nix/store/85q0s981ybm9yvsgmkkwdvjlpkapzlvi-test-torch.drv' failed to produce output path for output 'out'
❯ nom build -f test-torch.nix --arg nixpkgs '<nixpkgs>' --argstr preset opencv4
test-opencv> building '/nix/store/idv6hj0gk1mrrwirmqmwpx0yhcwcs5kp-test-opencv4.drv'
test-opencv> Testing nixpkgs=24.11pre-git
test-opencv>   stdenv.cc.cc: gcc-13.3.0
test-opencv>   backednStdenv.cc.cc: gcc-12.3.0
test-opencv> libopencv_cudastereo.so correctly loads stdenv.cc.cc.lib
```
