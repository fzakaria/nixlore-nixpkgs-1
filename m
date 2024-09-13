From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Handling multiple versions of CUDA libraries in the same closure
Date: Fri, 13 Sep 2024 19:26:23 +0000
Message-ID: <341650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341650
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When multiple versions of CUDA libraries are in the same closure, the order they are discovered and loaded by different packages is unclear.

This is issue is meant to track progress toward documentation, tools, and tests to communicate and ensure that libraries are loaded in a predictable and deterministic fashion.

As an example (courtesy of @SomeoneSerge), we should have tests which ensure both of the following work:
```python
# test1
import torch
torch.randn(10, 10, device="cuda").sum().item()
import cv2
# do something with cv2 and cuda

# test2
import cv2
# do something with cv2 and cuda
import torch
torch.randn(10, 10, device="cuda").sum().item()
```
#### Related Links

##### PRs

- https://github.com/NixOS/nixpkgs/pull/341471

##### Issues

- https://github.com/NixOS/nixpkgs/pull/339619

### Notify maintainers

@NixOS/cuda-maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341650
