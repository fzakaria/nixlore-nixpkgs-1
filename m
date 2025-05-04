From: "jcstryker" <jcstryker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.k3s: autoDeployCharts does not support helm charts sourced using oci protocol
Date: Sun, 04 May 2025 18:48:39 +0000
Message-ID: <404184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404184
X-GitHub-Login: jcstryker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When defining `autoDeployCharts` blocks in the `services.k3s` module, an error is produced if `autoDeployCharts.foo.repo` is set to an OCI repository.

### Steps to reproduce

1. Define the following block with an existing k3s deployment using the `services.k3s`
```
{
  services.k3s = {
    ...
    autoDeployCharts = {
      argo-cd = {
        name = "argo-cd";
        repo = "oci://ghcr.io/argoproj/argo-helm/argo-cd";
        version = "7.9.0";
        hash = "sha256:2976e7cb2674bc0868b4f97cced7e64571f3b5498928a4825032bb4d69aa7bdc";
      };
    };
  };
}
```
2. Execute `run0 nixos-rebuild switch --flake ...`

### Expected behaviour

Helm chart manifest would be successfully applied to the k3s cluster.

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/z8l73gjjv3wsl0i04amdql50nsa1i0x0-oci---ghcr.io-argoproj-argo-helm-argo-cd-argo-cd-7.9.0.tgz.drv' failed with exit code 1;
       last 1 log lines:
       > Error: looks like "oci://ghcr.io/argoproj/argo-helm/argo-cd" is not a valid chart repository or cannot be reached: ghcr.io/argoproj/argo-helm/argo-cd/index.yaml@: not found
       For full logs, run:
         nix log /nix/store/z8l73gjjv3wsl0i04amdql50nsa1i0x0-oci---ghcr.io-argoproj-argo-helm-argo-cd-argo-cd-7.9.0.tgz.drv
error: 1 dependencies of derivation '/nix/store/zywjq2b4vhbmfgin8vh2qmkdyapkn63z-10-k3s.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/84ijb4diwysw6xf2w7y8ri59cncfn9g2-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c98hiv59ijk07ajjf3n5zjindc81bzhx-etc.drv' failed to build
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4-zen1, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`

### Notify maintainers

@rorosen @marcusramberg 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404184
