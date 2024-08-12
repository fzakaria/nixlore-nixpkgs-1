From: "James-E-A" <James-E-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCL "Clover" Mesa drivers not being picked up by tooling
Date: Mon, 12 Aug 2024 17:38:27 +0000
Message-ID: <334189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334189
X-GitHub-Login: James-E-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For Clover-supported \(non-ROCm-supported\) hardware, `clinfo` isn't picking up on the drivers that `mesa.opencl` exposes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS 24.05 on any system with a TeraScale 3 or older AMD GPU — that is, any system using the `radeon` driver
2. ```bash
   nix-shell -p clinfo mesa mesa.opencl strace
   ```
3. Observe that the necessary libraries **really have been built**:
   ```bash
   find ${buildInputs} \( -name 'libMesaOpenCL.so' -o -name 'pipe_*.so' \)
   ```
4. Observe that `clinfo` checks for these libraries *only* within `"/nix/store/…-ocl-icd-2.3.2/lib/"` — so fails to find the Clover drivers, resulting in 0 available OpenCL platforms:
   ```bash
   strace clinfo 2>&1 | grep -E '(libOpenCL.so|pipe_*.so|Number of platforms)'
   ```

### Expected behavior
I expected clinfo to correctly pick up the presence of these drivers, which are available in Ubuntu as ["mesa-opencl-icd"](https://packages.ubuntu.com/noble/amd64/mesa-opencl-icd/filelist) and are available in Arch as ["opencl-clover-mesa"](https://archlinux.org/packages/extra/x86_64/opencl-clover-mesa/#pkgfiles).

### Additional context
- https://github.com/NixOS/nixpkgs/issues/62933
- I do not currently have access to any GCN 1 or newer AMD GPU, so I cannot check whether [`rocmPackages.clr.icd`](https://github.com/NixOS/nixpkgs/blob/24.05/pkgs/development/rocm-modules/6/clr/default.nix#L157) would have resolved this error.
  * \(For good measure, I tried the "Steps to reproduce" again including that package anyway; it did not affect the results.\)
- My TeraScale 2 GPU *is* working with OpenGL, reporting renderer string `AMD TURKS (DRM 2.50.0 / 6.6.44, LLVM 17.0.6)`.

### Notify maintainers

@sbruder  
@Madouura  
@K900

### Metadata
```console
[lain@CNU352DG8J-nxo:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.3690.21cc704b5e91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334189
