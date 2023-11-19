From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA: nvvp requires Java 8
Date: Sun, 19 Nov 2023 16:11:02 +0000
Message-ID: <268528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268528
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

According to [the NVVP docs](https://docs.nvidia.com/cuda/profiler-users-guide/index.html#setting-up-java-runtime-environment), nvvp requires a Java 8 environment by default. Right now, just starting `nvvp` from `cudaPackages.cuda_nvvp` won't work, as it's not included with the derivation

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpgs#cudaPackages.cuda_nvvp --impure`
2. `nvvp`

### Expected behavior
NVVP starts normally.

### Additional context
If I add `openjdk8` to the environment (e.g. `nix shell nixpkgs#cudaPackages.cuda_nvvp nixpkgs#openjdk8`) it starts, but then crashes with an SWT error, saying it can't load the SWT library (though it's trying to load from my HOME, for some reason)

### Notify maintainers
@NixOS/cuda-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268528
