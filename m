From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdfarranger: fails with python 3.13.4
Date: Thu, 26 Jun 2025 10:14:57 +0000
Message-ID: <420185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420185
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

This is an upstream bug documented and fixed over there [1].

[1]: https://github.com/pdfarranger/pdfarranger/issues/1238

### Steps to reproduce
```sh
$ pdfarranger
Traceback (most recent call last):
  File "/nix/store/wjnacwk4aff25d9q7cq630xi9f0kn5pi-pdfarranger-1.12.0/bin/.pdfarranger-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/wjnacwk4aff25d9q7cq630xi9f0kn5pi-pdfarranger-1.12.0/lib/python3.13/site-packages/pdfarranger/pdfarranger.py", line 3167, in main
    PdfArranger().run(sys.argv)
    ~~~~~~~~~~~^^
  File "/nix/store/wjnacwk4aff25d9q7cq630xi9f0kn5pi-pdfarranger-1.12.0/lib/python3.13/site-packages/pdfarranger/pdfarranger.py", line 303, in __init__
    multiprocessing.set_start_method('spawn')
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/multiprocessing/context.py", line 247, in set_start_method
    raise RuntimeError('context has already been set')
RuntimeError: context has already been set
```
### Expected behaviour

Start `pdfarranger`

### Screenshots

_No response_

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250624.d55185d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2cyp8yqn1j13hyyc0lyiy4s0s6mysm1j-source`

### Notify maintainers

@symphorien @Endle

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420185
