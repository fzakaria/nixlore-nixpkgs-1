From: "HiroseKoichi" <HiroseKoichi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llama-cpp uses the wrong cmake flag to build for ROCM
Date: Thu, 12 Dec 2024 20:11:41 +0000
Message-ID: <364708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364708
X-GitHub-Login: HiroseKoichi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## llama-cpp uses the wrong cmake flag to build for ROCM

The cmake flag to enable ROCM support in llamacpp has changed from  `GGML_HIPBLAS` to [`GGML_HIP`](https://github.com/ggerganov/llama.cpp/pull/10524). The [llama-cpp](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ll/llama-cpp/package.nix#L144) package in Nixos still uses `GGML_HIPBLAS` to build on ROCM enabled systems, which results in llamacpp being built with only CPU support:

```
warning: not compiled with GPU offload support, --gpu-layers option will be ignored
warning: see main README.md for information on enabling GPU BLAS support
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add `llama-cpp` to `environment.systemPackages` in configuartion.nix
2. Rebuild the configuration with `nixos-rebuild switch`
3. Attempt to run a model using llama-server, which notifies you that llamacpp was not built with GPU support

## Expected behavior

Llama-cpp being built with GPU support on AMD hardware.

## Additional context

A workaround is to add an overlay to the package to include the new cmake flag:
```
((pkgs.llama-cpp.overrideAttrs (finalAttrs: previousAttrs: {
cmakeFlags = (previousAttrs.cmakeFlags ++ [ "-DGGML_HIP=ON" ]);
})).override { rocmSupport = true; })
```

This results in llama-cpp successfully being built with GPU support on AMD hardware.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 24.11 (Vicuna), 24.11.710905.a0f3e10d9435`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@dit7ya, @elohmeier, @philiptaron, @xddxdd 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364708
