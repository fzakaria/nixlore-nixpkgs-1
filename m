From: "crumohr" <crumohr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RKE2 crashes on startup because of incorrect image
Date: Tue, 17 Sep 2024 17:50:01 +0000
Message-ID: <342593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342593
X-GitHub-Login: crumohr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

RKE2 crashes because of missing image

### Steps To Reproduce

1. run `rke2 server`

### Screenshots

```
INFO[0009] Checking local image archives in /var/lib/rancher/rke2/agent/images for index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty
WARN[0009] Failed to load runtime image index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty from tarball: no local image available for index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty: not found in any file in /var/lib/rancher/rke2/agent/images: image not found
INFO[0009] Checking local image archives in /var/lib/rancher/rke2/agent/images for index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty
WARN[0009] Failed to load runtime image index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty from tarball: no local image available for index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty: not found in any file in /var/lib/rancher/rke2/agent/images: image not found
INFO[0009] Pulling runtime image index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty
WARN[0011] Failed to get image from endpoint: GET https://index.docker.io/v2/rancher/rke2-runtime/manifests/v1.30.4-dev.877838a0-dirty: MANIFEST_UNKNOWN: manifest unknown; unknown tag=v1.30.4-dev.877838a0-dirty
FATA[0011] failed to get runtime image index.docker.io/rancher/rke2-runtime:v1.30.4-dev.877838a0-dirty: all endpoints failed: GET https://index.docker.io/v2/rancher/rke2-runtime/manifests/v1.30.4-dev.877838a0-dirty: MANIFEST_UNKNOWN: manifest unknown; unknown tag=v1.30.4-dev.877838a0-dirty
```

### Additional context

Commit [9628367](https://github.com/NixOS/nixpkgs/commit/96283678b647cd7b4d5d77f1176ffc52e269cde4) set incorrect values

### Notify maintainers

@mogeko 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.10.7-orbstack-00280-gd3b7ec68d3d4, NixOS, 24.05 (Uakari), 24.05.4974.8f7492cce289`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05.4974.8f7492cce289"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342593
