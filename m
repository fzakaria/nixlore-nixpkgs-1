From: "janik-git" <janik-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncu (nsight_compute) fails in finding nsight-compute directory
Date: Sun, 11 Feb 2024 15:13:00 +0000
Message-ID: <288059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288059
X-GitHub-Login: janik-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `cudaPackages_11_8.nsight_compute`  and subsequently calling `ncu` leads to 
`ERROR : nsight-compute directory is not found under /nix/store/wyb1jvq175232ncw6v173bv1n62091ri-nsight_compute-2022.3.0.22/bin/../ or /opt/nvidia. Nsight Compute is not installed on your system.`

### Steps To Reproduce
Steps to reproduce the behavior:
`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p cudaPackages_11_8.nsight_compute`

### Expected behavior
Expected behavior can be achieved by manually navigating to `/nix/store/wyb1jvq175232ncw6v173bv1n62091ri-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/ncu`


### Additional context
Using a different version (cudaPackages_11.nsight_compute) leads to the same behavior.
While _12 fails building because auto-patchelf could not satisfy dependency,
https://github.com/NixOS/nixpkgs/issues/276597#issue-2055303305

### Notify maintainers
@NixOS/cuda-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir), 23.11.20240110.3dc440f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288059
