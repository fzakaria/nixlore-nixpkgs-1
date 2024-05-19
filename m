From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.curio (impurity issue?)
Date: Sun, 19 May 2024 02:14:02 +0000
Message-ID: <312780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312780
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build 'github:NixOS/nixpkgs/master#python311Packages.curio' --rebuild`
2. Observe that the test `tests/test_workers.py::test_cpu` fails

Note the `--rebuild`, as this package is [successfully building in Hydra](https://hydra.nixos.org/build/259896940), so I can only assume this is an impurity or non-determinism issue.

### Build log

https://gist.github.com/Qyriad/f2387d0fd7ebb61f5270dc6a3d3b544d

### Additional context

- I reproduced this on Nixpkgs commit 68ead29211bb9890f494af3a8b5643a831d9d4c4.
- `python312Packages.curio` *and* `python310Packages.curio` both succeed without issue

### Notify maintainers

@pbsds 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240517.4a6b83b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240518-62b1adf
 - nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`
```

(Note: it says "Lix" as that's the primary Nix on my system, but I also reproduced this with Nix 2.18 with `sudo nix run 'nixpkgs#nixVersions.nix_2_18' -- build 'github:NixOS/nixpkgs/master#python311Packages.curio' --rebuild --store local`, so this is certainly not a Lix-specific issue)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312780
