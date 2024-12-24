From: "ykttt" <ykttt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: virtualbox-7.1.4
Date: Tue, 24 Dec 2024 08:09:05 +0000
Message-ID: <367844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367844
X-GitHub-Login: ykttt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *virtualbox-7.1.4* with kvm enabled

## Build log

Build Log
```
error: builder for '/nix/store/rd90mhzc74q5qz7j6vni22i5mk1ri4v7-virtualbox-7.1.4-kvm-dev-20240828.patch.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20240828/kvm-backend-7.1.4-dev-20240828.patch
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download virtualbox-7.1.4-kvm-dev-20240828.patch from any mirror
       For full logs, run 'nix log /nix/store/rd90mhzc74q5qz7j6vni22i5mk1ri4v7-virtualbox-7.1.4-kvm-dev-20240828.patch.drv'.
```
## Additional context

The download link for the kvm-backend patch in the build script is incorrect. It looks like `finalAttrs.kvmPatchVersion` was not updated to match the latest release.

The correct `finalAttrs.kvmPatchVersion` for version `7.1.4` should be `20241220`, as seen in [this link ](https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20241220/kvm-backend-7.1.4-dev-20241220.patch)
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241211.5d67ea6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/rhn4fkh7hqjlqs9j6naaq623qpl62yz0-source`

## Notify maintainers

@SuperSandro2000

---
Note for maintainers: Please tag this issue in your PR.
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367844
