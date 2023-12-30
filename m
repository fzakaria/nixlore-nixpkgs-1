From: "acelinkio" <acelinkio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes-helm defaults to kubeVersion v1.20.0
Date: Sat, 30 Dec 2023 05:52:34 +0000
Message-ID: <277657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277657
X-GitHub-Login: acelinkio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Helm defaults to a kubeVersion 1.20.0, which is 3 years old.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p kubernetes-helm`
2. `helm template argocd argo-cd --repo https://argoproj.github.io/argo-helm`
3. Returns `Error: chart requires kubeVersion: >=1.23.0-0 which is incompatible with Kubernetes v1.20.0`

### Expected behavior
Would expect that helm defaults to a kubeVersion that is apart of the supported Kubernetes compatibility.  helm 3.12 should support something similar to kubeVersion 1.25 accorsing to their version skew, https://helm.sh/docs/topics/version_skew/.  The last version of helm to officially support 1.20 was 5 minor version ago

### Screenshots

### Additional context
Unclear where this default version is being defined.  Downloading the corresponding binary directly from get.helm.sh (example: https://get.helm.sh/helm-v3.13.2-linux-amd64.tar.gz) does not encounter this issue

### Notify maintainers
@rlupton20 @edude03 @saschagrunert @Frostman @diegobfernandez @techknowlogick

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.20231210.781e2a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(nixos): `""`
 - channels(root): `"nixos-23.05, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277657
