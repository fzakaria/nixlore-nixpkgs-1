From: "bLuka" <bLuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing package license on unstable: cudaPackages.* are now unfree
Date: Sun, 19 May 2024 00:47:43 +0000
Message-ID: <312766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312766
X-GitHub-Login: bLuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Summary**

In order to whitelist CUDA packages license, we currently have to either whitelist CUDA packages one by one, or allow `lib.licenses.unfree` on the whole system.

This is a bit bothersome since there’s a lot of CUDA packages with Nvidia EULA currently with the bare `lib.licenses.unfree` license attached (even though they get proper license match on [search.nixos.org](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=cuda_cccl).

I can’t figure out if the change was intended between `23.11` and `unstable`. For instance, for `cudaPackages.cuda_cccl`:
- On `23.11`, [it has `lib.licenses.nvidiaCudaRedist`](https://github.com/NixOS/nixpkgs/blob/bacb8503d3a51d9e9b52e52a1ba45e2c380ad07d/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix#L169C49-L171C7)
- On `unstable`, [it has `lib.licenses.unfree`](https://github.com/NixOS/nixpkgs/blob/4a6b83b05df1a8bd7d99095ec4b4d271f2956b64/pkgs/development/cuda-modules/generic-builders/manifest.nix#L344)

**Proposed change**

I didn’t want to push a PR as I don’t know if it would have side effects to unexpected packages, but I believe we could replace `licenses.unfree` by `licenses.nvidiaCudaRedist` on [`pkgs/development/cuda-modules/generic-builders/manifest.nix:344`](https://github.com/NixOS/nixpkgs/blob/4a6b83b05df1a8bd7d99095ec4b4d271f2956b64/pkgs/development/cuda-modules/generic-builders/manifest.nix#L344).

Would that make sense?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312766
