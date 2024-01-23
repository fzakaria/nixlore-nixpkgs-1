From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rusticl broken: "GLIBC_2.38 not found"
Date: Tue, 23 Jan 2024 15:59:06 +0000
Message-ID: <283259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283259
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `hardware.opengl.extraPackages = [ pkgs.mesa.opencl ];` and rebuild NixOS
2. run clinfo
3. 0 OpenCL platforms detected
4. run `LD_DEBUG=libs clinfo` for detailed library loading logs, ending in an error message:
```
      6108:	/nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6: error: version lookup error: version `GLIBC_2.38' not found (required by /nix/store/hxigprhy2r2bw782d1f3bph1pc3csxcr-mesa-23.3.3-opencl/lib/libRusticlOpenCL.so) (fatal)
```

### Expected behavior
clinfo should print Rusticl as a detected OpenCL platform (with or without any actual devices depending on hardware configuration and the `RUSTICL_ENABLE` env variable)

### Notify maintainers

@vcunat @K900 @primeos 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240123.0e0b162`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283259
