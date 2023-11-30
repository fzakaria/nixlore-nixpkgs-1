From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_python3Packages.openai-triton_2.0.0_=E2=86=92_2?= =?utf-8?q?.1.1?=
Date: Thu, 30 Nov 2023 15:12:43 +0000
Message-ID: <271212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271212
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: python3Packages.openai-triton
- Latest released version: 2.1.1 (*)
- Current version on the unstable channel: 2.0.0
- Current version on the stable/release channel: 2.0.0
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

PyTorch's `torch.compile` is/will be broken by #259068 (which is fine, because `python3Packages.openai-triton` is a separate package and should be updated separately).

Triton lives doesn't seem to be cutting releases. PyTorch has pinned commits they use:

- CUDA: e6216047b8b0aef1fe8da6ca8667a3ad0a016411 
  https://github.com/pytorch/pytorch/blob/4c55dc50355d5e923642c59ad2a23d6ad54711e7/.ci/docker/ci_commit_pins/triton.txt#L1
- ROCm: 34f8189eae57a23cc15b4b4f032fe25757e0db8e
  https://github.com/pytorch/pytorch/blob/4c55dc50355d5e923642c59ad2a23d6ad54711e7/.ci/docker/ci_commit_pins/triton-rocm.txt#L1

Their CI uses these commits to fetch Triton from the corresponding repo (upstream for CUDA, and the AMD's fork for ROCm):

https://github.com/pytorch/pytorch/blob/4c55dc50355d5e923642c59ad2a23d6ad54711e7/.ci/docker/common/install_triton.sh#L15-L21

```bash
if [ -n "${ROCM_VERSION}" ]; then
  TRITON_REPO="https://github.com/ROCmSoftwarePlatform/triton"
  TRITON_TEXT_FILE="triton-rocm"
else
  TRITON_REPO="https://github.com/openai/triton"
  TRITON_TEXT_FILE="triton"
fi
```

This presents some complications for us, at least for the release of Triton which corresponds to PyTorch 2.1.1 -- we have different sources for CUDA and ROCm. (Hopefully this will be resolved as upstream continue to merge fixes for ROCm.)

Relatedly, I had apparently tried to do this bump some time ago. That may be useful: https://github.com/ConnorBaker/nixpkgs/commit/3071319592d3ef17a04bd5dc582f0d2693af8224

**Notify maintainers**

@NixOS/cuda-maintainers @NixOS/rocm-maintainers @SomeoneSerge @Madouura 

-----

Note for maintainers: Please tag this issue in your PR.

**Priorities**

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271212
