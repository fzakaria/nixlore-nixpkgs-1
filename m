From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.setupCudaHook: <crt/host_defines.h> not visible to the host compiler
Date: Tue, 09 Jan 2024 17:17:18 +0000
Message-ID: <279872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279872
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Our `${cuda_nvcc}/bin/nvcc.profile` contains `INCLUDES        +=  "-I/nix/store/rzmh6kycxiimqpbbzwwwrd1gvwiq7qm7-cuda_nvcc-11.8.89-dev/include" $(_SPACE_)` which probably makes it visible when compiling a `.cu` file (useless?). With the host part however, I'm still observing

```
       > /nix/store/6xbwsr4z38idr6c0kv62rjy8fdjxjz4y-cuda_cudart-11.8.89/include/vector_types.h:65:10: fatal error: crt/host_defines.h: No such file or directory
       >    65 | #include "crt/host_defines.h"
```

We should update the hook (I guess) to extend something like NIX_CFLAGS_COMPILE instead

@NixOS/cuda-maintainers 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279872
