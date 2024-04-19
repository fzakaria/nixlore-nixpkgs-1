From: "mevatron" <mevatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Blender with CUDA
Date: Fri, 19 Apr 2024 19:28:46 +0000
Message-ID: <303489.c2067168504@nixpkgs.nixlore.dev>
In-Reply-To: <303489@nixpkgs.nixlore.dev>
References: <303489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303489#issuecomment-2067168504
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing something with cuda-toolkit maybe related in nixpkgs-unstable/ollama?

```
error: builder for '/nix/store/g9dda5xggh2lpz464d1fsyf6285l5b3i-cuda-toolkit.drv' failed with exit code 1;
       last 3 log lines:
       > warning: collision between `/nix/store/3csipjn30fjsa4lmxj68pb7wp1cbg6yn-cuda_cudart-12.2.140/LICENSE' and `/nix/store/hqvwymsafsxvrnlwn7jyhdmjj4m5c9c6-cuda-merged-12.2/LICENSE'
       > created 391 symlinks in user environment
       > rm: cannot remove '/nix/store/qlm47mx7h7r31l4gwrzimb1bik38k3y4-cuda-toolkit/lib64': No such file or directory
       For full logs, run 'nix log /nix/store/g9dda5xggh2lpz464d1fsyf6285l5b3i-cuda-toolkit.drv'.
error: 1 dependencies of derivation '/nix/store/ca49n10z082walb1p3zk3rcq3c2i2k6n-ollama-0.1.31.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r3vka882rnynb0fb10vf849b6dh8dmiy-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9ax36sjn7x37h2vmd2j06jg1i8ar8p01-unit-ollama.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/adngv55zrwchpdanbwrz35lx8c39x840-nixos-system-io-23.11.20240417.e402c3e.drv' failed to build
```


```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 23.11 (Tapir), 23.11.20240411.51651a5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
