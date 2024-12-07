From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.curio
Date: Sat, 07 Dec 2024 03:55:50 +0000
Message-ID: <362674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362674
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *python313Packages.yt-dlp*

## Build log

Build Log
```
       > ImportError while loading conftest '/private/tmp/nix-build-python3.13-curio-1.6.drv-0/curio-1.6/tests/conftest.py'.
       > tests/conftest.py:5: in <module>
       >     from curio.monitor import Monitor
       > curio/monitor.py:58: in <module>
       >     import telnetlib
       > E   ModuleNotFoundError: No module named 'telnetlib'
       For full logs, run 'nix log /nix/store/vcf3vqv5y4nsf1v5mass1xm1zgjbwpfm-python3.13-curio-1.6.drv'.
error: 1 dependencies of derivation '/nix/store/hz2581hspvp2kx6s7vl3rxzzbx3ak648-python3.13-sniffio-1.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1g86szsg9ag5kaj4vf4d3gp5q4hjapy4-python3.13-trio-0.26.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6qy8s1vn6yzaf0gc995xv8zmabi6d8wi-python3.13-jeepney-0.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hqhcvhdbv7n3i3bnbk7qa4vy9c1bpps2-python3.13-secretstorage-3.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rp5m41kjmv8gk05qmq6h49jcck2g1k8b-yt-dlp-2024.12.3.drv' failed to build

```
## Additional context

It seems like python-curio hasn't had a release since 2022 but commit in the master branch of curio from 2024 fixes the telnetlib issue...
Related https://github.com/python-trio/sniffio/issues/34#issuecomment-2524851493

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362674
