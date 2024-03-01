From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Dlib_won=E2=80=99t_use_CUDA_without_setting_nixpkgs.config.cuda?= =?utf-8?q?Support_to_true.?=
Date: Fri, 01 Mar 2024 10:59:54 +0000
Message-ID: <292532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292532
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I noticed that in this line https://github.com/NixOS/nixpkgs/blob/1dfd9a62f32d09b918744985efb1b18e542f30d9/pkgs/development/libraries/dlib/default.nix#L57 code actually checks true value of `config.cudaSupport` not `cudaSupport` that is declared at the top. Because of this, dlib doesn’t find the cuDNN libraries and compile without CUDA support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Compile with and without `nixpkgs.config.cudaSupport`
2. Check logs of both dlib compilation. One with `nixpkgs.config.cudaSupport = true;` will tell that it found cuda and cuDNN and dlib will use cuda, other will fail to find cuDNN and will tell that CUDA installation maybe incomplete and disables CUDA support.

### Expected behavior
When the cudaSupport option defined in Dlib is enabled, dlib can be compiled with CUDA support without setting `nixpkgs.config.cudaSupport` to true

### Notify maintainers
@RobbieBuxton 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(denis): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292532
