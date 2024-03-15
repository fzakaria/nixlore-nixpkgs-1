From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torchWithCuda: lazy loading nvrtc
Date: Fri, 15 Mar 2024 15:47:56 +0000
Message-ID: <296179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296179
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Pytorch uses `dlopen` to load `libnvrtc.so` without publicly declaring a dependency on it: https://github.com/pytorch/pytorch/blob/014f91a9d9f94ac9a7f0711600240d7cd7f69844/aten/src/ATen/cuda/detail/LazyNVRTC.cpp#L78-L83. No declaration -> no runpaths preserved after installation -> `dlopen` fails.

### Steps To Reproduce
Steps to reproduce the behavior:

1. `nix run github:SomeoneSerge/dust3r.nix/cf159ccbab05b6b023b8f5050572adfa21b30a34#pretrained`;
2. open the web page;
3. feed 2+ images;
4. Observe a runtime error
```
  File "/nix/store/c64592rcivfc0w373nfh41j9lshb0w3s-python3.11-roma-unstable-2024-02-26/lib/python3.11/site-packages/roma/mappings.py", line 77, in procrustes
    R, DS = _ProcrustesManualDerivatives.apply(M, force_rotation, regularization, gradient_eps)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/n33zdaqxa8j711plws8xyjpzdnw0idmr-python3.11-torch-2.2.1/lib/python3.11/site-packages/torch/autograd/function.py", line 553, in apply
    return super().apply(*args, **kwargs)  # type: ignore[misc]
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/c64592rcivfc0w373nfh41j9lshb0w3s-python3.11-roma-unstable-2024-02-26/lib/python3.11/site-packages/roma/mappings.py", line 22, in forward
    flip = (torch.det(U) * torch.det(V) < 0)
    ^^^^^^^^^^^^
RuntimeError: Error in dlopen for library libnvrtc.so.12and libnvrtc-26bfb51d.so.12
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@NixOS/cuda-maintainers

# Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296179
