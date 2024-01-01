From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.torchWithRocm: segfaults depending on the import order
Date: Mon, 01 Jan 2024 17:44:16 +0000
Message-ID: <278106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
❯ nix-shell '<nixpkgs>' --arg config '{ rocmSupport = true; }' -p 'python3.withPackages (ps: [ ps.torch ps.scipy ])'
>>> import scipy.optimize
>>> import torch
Segmentation fault (core dumped)
```
But at the same time:
```
>>> import torch
>>> import scipy.optimize
>>>
```
### Additional context

Notably, the error doesn't concern `cudaSupport = true` nor the CPU-only torch. We've encountered errors like these e.g. with CUDA before, that time because of the libstdc++ mismatches I believe. In this case both libc and libstdc++ are used consistently. I tried looking at `LD_DEBUG=libs`, but so far didn't notice anything illuminating: https://gist.github.com/SomeoneSerge/30ac412bcb32ec2a599ea94d40ddf6ab#file-b-diff. In particular, regarless of the import order, the python interpreter loads the same libstdc++, so that's definitely not the issue:
```
❯ LD_DEBUG=libs python a.py |& rg libstdc | rg calling
   2370237:     calling init: /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libstdc++.so.6
   2370237:     calling fini: /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libstdc++.so.6 [0]
❯ LD_DEBUG=libs python b.py |& rg libstdc | rg calling
   2371412:     calling init: /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libstdc++.so.6
Segmentation fault (core dumped)
```
### Notify maintainers

@NixOS/rocm-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix eval --impure --expr "<nixpkgs>"
/nix/store/5acdh8xyry0kdvp6xla2hw7wf3zkphkl-source
❯ nix flake metadata nixpkgs
Resolved URL:  path:/nix/store/5acdh8xyry0kdvp6xla2hw7wf3zkphkl-source?lastModified=1703438236&narHash=sha256-aqVBq1u09yFhL7bj1/xyUeJjzr92fXVvQSSEx6AdB1M%3D&rev=5f64a12a728902226210bf01d25ec6cbb9d9265b
Locked URL:    path:/nix/store/5acdh8xyry0kdvp6xla2hw7wf3zkphkl-source?lastModified=1703438236&narHash=sha256-aqVBq1u09yFhL7bj1/xyUeJjzr92fXVvQSSEx6AdB1M%3D&rev=5f64a12a728902226210bf01d25ec6cbb9d9265b
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/5acdh8xyry0kdvp6xla2hw7wf3zkphkl-source
Revision:      5f64a12a728902226210bf01d25ec6cbb9d9265b
Last modified: 2023-12-24 17:17:16
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278106
