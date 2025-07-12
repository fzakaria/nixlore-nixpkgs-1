From: "sergei1152" <sergei1152@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.13-sentence-transformers-5.0.0 : Build failure with failing test: AssertionError: Sparse operations took too long!
Date: Sat, 12 Jul 2025 22:01:28 +0000
Message-ID: <424692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424692
X-GitHub-Login: sergei1152
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Tried to build openwebui. I think this python package is a dependency, and I got a build failure due to a test failing.

My flake.lock for nix-pkgs unstable:
```
      "locked": {
        "lastModified": 1751984180,
        "narHash": "sha256-LwWRsENAZJKUdD3SpLluwDmdXY9F45ZEgCb0X+xgOL0=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "9807714d6944a957c2e036f84b0ff8caf9930bc0",
        "type": "github"
      }
```
### Steps to reproduce

I have the following in my nix config:
```
  services.open-webui = {
    enable = true;
    host = "127.0.0.1";
    port = serviceMapping.openwebui.port;

    package = pkgs-unstable.open-webui;

    environmentFile = config.age.secrets."openwebui/env".path;

    environment = {
      WEBUI_URL = "${serviceMapping.basePath serviceMapping.openwebui}";
      ENV = "prod";
      OLLAMA_BASE_URL = "${serviceMapping.basePath serviceMapping.ollama}";
      WEBUI_AUTH_COOKIE_SECURE = "true";
      WEBUI_AUTH_COOKIE_SAME_SITE = "strict";
    };
  };
```
Namely, the `pkgs-unstable.open-webui` is the package I'm trying to build with the `python3.13-sentence-transformers` that seems to be failing.

### Expected behaviour

Build openweb-ui without issues.

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/vm4940sd2rd73s6hlqqwc4p5rxbv1f4x-python3.13-sentence-transformers-5.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > cos_sim                   | 0.989144        | 2.907598        | 2.94
       > dot_score                 | 0.469722        | 2.485458        | 5.29
       > manhattan_sim             | 0.163513        | 5.611793        | 34.32
       > euclidean_sim             | 0.768112        | 4.642177        | 6.04
       > pairwise_cos_sim          | 0.711554        | 0.704064        | 0.99
       > pairwise_dot_score        | 0.022439        | 0.227683        | 10.15
       > pairwise_manhattan_sim    | 0.393344        | 0.519200        | 1.32
       > pairwise_euclidean_sim    | 0.348449        | 0.386721        | 1.11
       >
       > Average Performance:
       > Time - Sparse: 0.483285s
       > Time - Dense: 2.185587s
       > Average speedup: 7.77x
       > ------------------------------ Captured log call -------------------------------
       > WARNING  sentence_transformers.util:util.py:208 Using scipy for sparse Manhattan similarity computation.
       > =============================== warnings summary ===============================
       > tests/test_sparse_tensor.py::test_cos_sim_sparse
       >   /build/source/sentence_transformers/util.py:125: UserWarning: Sparse CSR tensor support is in beta state. If you miss a functionality in the sparse tensor support, please submit a feature request to https://github.com/pytorch/pytorch/issues. (Triggered internally at /build/pytorch/aten/src/ATen/SparseCsrTensorImpl.cpp:53.)
       >     return torch.mm(a_norm, b_norm.transpose(0, 1)).to_dense()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_sparse_tensor.py::test_performance_with_large_vectors - AssertionError: Sparse operations took too long!
       > assert np.float64(0.483284592628479) < 0.1
       > ===== 1 failed, 55 passed, 4 skipped, 449 deselected, 1 warning in 31.25s ======
       For full logs, run:
         nix log /nix/store/vm4940sd2rd73s6hlqqwc4p5rxbv1f4x-python3.13-sentence-transformers-5.0.0.drv
error: 1 dependencies of derivation '/nix/store/dym6lyvxi2hcln23aq5jd2kfmmxaxz1b-open-webui-0.6.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sqskyhzn23in2vqkd3vwkmx7br7z070a-unit-open-webui.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2cc2wqqhgjvv9mcw6npmk8d8qh2i4n0m-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v7swm6kwgzd1xzirrxy118wqnbg17ivr-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f13vzdnprmc5wxm750b2wj3ib29ipisf-nixos-system-nixnas-25.05.20250710.10e6872.drv' failed to build
```
### Additional context

_No response_

### System metadata
```
[I] ➜  nixos_system_config git:(master) ✗ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`
```
### Notify maintainers

@dit7ya

@drupol @shivaraj-bh

^ Tagging the maintainers of the openwebui package as well, as I'm unsure if its an issue with the openwebui deriviation or the python dependency itself. Thank you!
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424692
