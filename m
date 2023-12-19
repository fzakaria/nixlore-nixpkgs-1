From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: TensorFlow with CUDA on aarch64-linux due to AArch64 intrinsics
Date: Tue, 19 Dec 2023 02:24:18 +0000
Message-ID: <275316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275316
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Build TensorFlow with CUDA for `aarch64-linux` using [this file](https://gist.github.com/hacker1024/68ae956346910e239ca99fe63a553bc1#file-default-nix) (a lot of work remains to be done for Nixpkgs)

   ```
   nix-build \
     --extra-substituters 'https://cuda-maintainers.cachix.org' \
     --extra-trusted-public-keys 'cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E=' \
     -I nixpkgs=channel:nixos-unstable \
     https://gist.github.com/hacker1024/68ae956346910e239ca99fe63a553bc1/archive/master.tar.gz
   ```

2. Wait about two hours (if on Oracle Cloud Free Tier with 4x Ampere A1 cores and 24GB RAM)

### Build log

https://gist.github.com/hacker1024/68ae956346910e239ca99fe63a553bc1#file-tensorflow_cuda_aarch64_log-txt

### Additional context

This appears to be due to the use of AArch64 intrinsic functions, which NVCC does not support. glibc had a similar problem that was fixed in #264599.

### Notify maintainers

@NixOS/cuda-maintainers @abbradar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11pre508595.2a9d660ff0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275316
