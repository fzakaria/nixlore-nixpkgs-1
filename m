From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.triton-bin (nixpkgs-unstable)
Date: Sun, 27 Oct 2024 17:49:20 +0000
Message-ID: <351717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351717
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Checkout `nixpkgs` branch `nixpkgs-unstable` on latest revision (86e78d3d2084ff87688da662cf78c2af085d8e73 at the time)
2. Build `python312Packages.triton-bin` with `NIXPKGS_ALLOW_UNFREE=1 nix build .#python312Packages.triton-bin --impure`
3. The build fails

### Build log
Full build log: https://pastebin.com/E3aXmcTJ

```
error: builder for '/nix/store/xff81hcml3vgdr6rnklqmb1sgz07q2nj-python3.12-triton-3.1.0.drv' failed with exit code 1;
       last 25 log lines:
       > /build
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed triton-3.1.0-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0
       > shrinking /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/_C/libproton.so
       > shrinking /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/_C/libtriton.so
       > shrinking /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/bin/cuobjdump
       > shrinking /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/bin/nvdisasm
       > shrinking /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/bin/ptxas
       > checking for references to /build/ in /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0...
       > patching script interpreter paths in /nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0
       > shrinking RPATHs of ELF executables and libraries in /nix/store/5pi24hh71yafcxdvfzggviw018j2yshl-python3.12-triton-3.1.0-dist
       > checking for references to /build/ in /nix/store/5pi24hh71yafcxdvfzggviw018j2yshl-python3.12-triton-3.1.0-dist...
       > patching script interpreter paths in /nix/store/5pi24hh71yafcxdvfzggviw018j2yshl-python3.12-triton-3.1.0-dist
       > Rewriting #!/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/bin/python3.12 to #!/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6
       > wrapping `/nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/bin/proton'...
       > Rewriting #!/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/bin/python3.12 to #!/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6
       > wrapping `/nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/bin/proton-viewer'...
       > chmod: cannot access '/nix/store/3pgvjqnl5c5wxzxppy8p3xpcp2kb3j79-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/third_party/cuda/bin/ptxas': No such file or directory
       For full logs, run 'nix log /nix/store/xff81hcml3vgdr6rnklqmb1sgz07q2nj-python3.12-triton-3.1.0.drv'.
```

### Additional context

Make `python312Packages.torch-bin` build fail, which is annoying because it supports cuda and is faster to build than `python312Packages.torch` with `cudaSupport` enabled (with cachix cuda-maintainers enabled).

### Notify maintainers

@junjihashimoto 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351717
