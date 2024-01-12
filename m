From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: mark source-based releases as broken if cudaSupport is false
Date: Fri, 12 Jan 2024 06:01:28 +0000
Message-ID: <280431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280431
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For source-available packages like CUDA samples, NCCL, NCCL-Tests, and Saxpy, we should mark them as broken if `cudaSupport` is false. My reasoning is this: when source-based packages generate code for GPUs, we should make certain `cudaSupport` is enabled. 

However, binary-based packages should not be marked as broken if `cudaSupport` is false (not explicitly anyway -- it's fine if they're broken due to a dependency on a package marked as broken) because they do not *generate* (or perhaps even contain!) GPU device code. As an example, `cuobjdump` doesn't require a GPU to run and should be usable even if `cudaSupport` is false (assuming `allowUnfree` is true).

@NixOS/cuda-maintainers @SomeoneSerge @samuela thoughts?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280431
