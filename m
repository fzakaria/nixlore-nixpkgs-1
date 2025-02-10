From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3: broken? apple libffi
Date: Mon, 10 Feb 2025 01:54:26 +0000
Message-ID: <380786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380786
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Someone just replaced ( https://github.com/NixOS/nixpkgs/pull/354108 ) libffi-mit with libffi-apple, somehow apple version is broken?
My program is working fine on commit eg.: 8c9fd3e564728e90829ee7dbac6edc972971cd0f
But with newer eg. 95ea544c84ebed84a31896b0ecea2570e5e0e236 it is crashing... because of replaced libffi in python3.
```
Assertion failed: (trampoline_handle), function ffi_trampoline_table_alloc_block_invoke, file ../src/closures.c, line 258.
Abort trap: 6
```
https://github.com/user-attachments/assets/05912209-832e-4683-bb80-57d1c2dc38ef

### Steps to reproduce

Don't know exactly. I installed python3+unicorn.

### Expected behaviour

maybe revert libffi-apple to libffi-mit, or don't use libffi-apple in python3

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/4hpdrd3qvj7nks3rrimqm2jdmcga8isc-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@reckenrode @emilazy
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380786
