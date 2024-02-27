From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Prometheus module in NixOS GCE VM
Date: Tue, 27 Feb 2024 04:57:34 +0000
Message-ID: <291737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291737
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. clone [example repo](https://github.com/dmvianna/hash-mismatch) (Don't worry, it is small)
2. run `nix build #example`

It fails in my machine (Fedora Linux running single user `nix`), but it succeeds in NixOS.

### Build log

[Full log](https://github.com/dmvianna/hash-mismatch/commit/d086288289b600512086c0584fcf651e85948485)

### Additional context

There is a _hash mismatch_ in `/nix/store/jvfhzshp2djbh9lk3jxrscb8dnq90a4d-rules-checkrules-checked`, which is not a file, but a symlink to `/nix/store/79anwpzm0jsz27yfyh52y71skvrv8s2k-prometheus.rules`. The most aggravating thing is that the latter is an **empty file**, both in my machine and in the other machines that build successfully.

## What did I try already?

- `nix build #example --option build-fallback true` -- fails as above
- `nix store verify --all --no-trust` -- returns nothing
- `rm -rf /nix`;
  `rm -rf ~/.cache/nix ~/.nix-channels ~/.nix-defexpr
  ~/.nix-profile`; `sudo rm -rf /etc/nix`;
  `sh <(curl -L https://nixos.org/nix/install) --no-daemon`
  -- removing **Nix** and reinstalling it did not fix the problem
- `nix flake update` -- still failing the same way
- Update the `nix`  binary from 2.19 to 2.20.3 -- no change

### Notify maintainers

@Drakonis @erdnaxe @tilpner @h7x4

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5-200.fc39.x86_64, Fedora Linux, 39 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - nixpkgs: `/home/dmvianna/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291737
