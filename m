From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles-unwrapped: Error applying patch
Date: Mon, 19 May 2025 08:03:26 +0000
Message-ID: <408641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408641
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

While updating my system where I have `bottles` installed, the `bottles-unwrapped` package failed to build.

### Steps to reproduce

1. Have `bottles` in your system config
  - I have this specifically
  ```
    (bottles.override {
      removeWarningPopup = true;
    })
  ```
2. `nix flake update`
3. `nixos-rebuild --use-remote-sudo boot`

### Expected behaviour

The bottles package building successfully or pulling from the cache

### Screenshots

_No response_

### Relevant log output

```console
> applying patch /nix/store/l6x20zr95qi2lpsxw8zayh9p9919fwpc-remove-unsupported-warning.patch
       > can't find file to patch at input line 7
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/bottles/frontend/windows/main_window.py b/bottles/frontend/windows/main_window.py
       > |index 79bf0d72..e37ca43e 100644
       > |--- a/bottles/frontend/windows/main_window.py
       > |index 79bf0d72..e37ca43e 100644
       > |--- a/bottles/frontend/windows/main_window.py
       > |+++ b/bottles/frontend/windows/main_window.py
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run:
         nix log /nix/store/9sgyfhkfiz3xr8jz3h4q0n3pqv0bnk25-bottles-unwrapped-51.21.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250510.d89fc19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ccfwxygjrarahgfv5865x2f828sjr5h0-source`

### Notify maintainers

@psydvl @SCOTT-HAMILTON @Gliczy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408641
