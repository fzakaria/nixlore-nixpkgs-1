From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llama-cpp
Date: Wed, 06 Dec 2023 23:09:43 +0000
Message-ID: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llama-cpp fails to build with `cudaSupport = true`
```
  nixpkgs.overlays = [
    inputs.nur.overlay
    (final: prev: {
      llama-cpp = prev.llama-cpp.override { cudaSupport = true; };
    })
  ];
```
### Build log
```
/build/source/ggml.c: In function 'ggml_init':
/build/source/ggml.c:2230:9: error: implicit declaration of function 'ggml_init_cublas' [-Werror=implicit-function-declaration]
 2230 |         ggml_init_cublas();
      |         ^~~~~~~~~~~~~~~~
/build/source/ggml.c: In function 'ggml_compute_forward':
/build/source/ggml.c:13707:21: error: implicit declaration of function 'ggml_cuda_compute_forward'; did you mean 'ggml_compute_forward'? [-Werror=implicit-function-declaration]
13707 |     bool skip_cpu = ggml_cuda_compute_forward(params, tensor);
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                     ggml_compute_forward
/build/source/ggml.c: In function 'ggml_get_n_tasks':
/build/source/ggml.c:15557:21: error: implicit declaration of function 'ggml_cuda_can_mul_mat'; did you mean 'ggml_can_mul_mat'? [-Werror=implicit-function-declaration]
15557 |                 if (ggml_cuda_can_mul_mat(node->src[0], node->src[1], node)) {
      |                     ^~~~~~~~~~~~~~~~~~~~~
      |                     ggml_can_mul_mat
cc1: some warnings being treated as errors
```
### Notify maintainers

@dit7ya @elohmeier

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.20231204.2c7f3c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272569
