From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Interaction between the accelerator back-end (CUDA and ROCm) support flags
Date: Tue, 21 Nov 2023 09:55:54 +0000
Message-ID: <268919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268919
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At this point we independently expose the global `config.cudaSupport` and `config.rocmSupport` options. We also have a number of package expressions of the form similar to:

```
{ ...
, config
, cudaSupport ? config.cudaSupport
, rocmSupport ? config.rocmSupport
}:

... {
  meta.broken =
    (cudaSupport && rocmSupport) # Sometimes the back-ends are mutually exclusive
    || !(cudaSupport || rocmSupport) # Sometimes at least one is required

}
```

There are many variations, both in the signature: `{ config, gpuBackend ? if config.cudaSupport then ... elif ... else ... }: ...`, and in the way incompatible combinations are handled: `assert (builtins.elem gpuBackend [ ... ])` instead of `broken = ...`.

We might want to find a more consistent approach

## Preliminary proposal

- Handle interaction at the individual package level, do nothing about the `config.xSupport` combinations.
- Rewrite the package expressions with `{ ..., gpuBackend  }: ...`
- In the first cycle, keep the existing `{cuda,rocm}Support` and `{with,enable}{Cuda,Rocm}` arguments. Set defaults to `null`. Whenever they aren't `null`, display a deprecation warning and set `gpuBackend` appropriately
- Do not `assert`, use `broken` instead. This way it's always the end-user's decision as to what builds to attempt (maybe the users extend `patches` and manage to relax the interaction rules)

CC @NixOS/cuda-maintainers @NixOS/rocm-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268919
