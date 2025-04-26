From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: Specify when to use `systemd`, `systemdLibs`, `systemdMinimal`, `systemd.dev`, and `udev`
Date: Sat, 26 Apr 2025 20:41:35 +0000
Message-ID: <402126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402126
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

It's unclear which package attributes to use when a program requires `libsystemd` or `libudev`

### Proposed solution

```markdown
Specify the idiomatic choices for some situations and the choices' differences in Nixpkgs documentation. Is there like a doc-comment system for package attributes? (Would be useful in https://github.com/NixOS/nixpkgs/issues/398473)

Throwing ideas around, outside of documentation:

All previous uses of the aforementioned attributes should probably be reviewed. E.g. use `udev` instead of `systemdLibs` when only libudev is required?

What about `eudev`? E.g. [niri-flake uses it](https://github.com/sodiboo/niri-flake/blob/8fdaf610c455d0b5b70374a21392a717be513b0f/flake.nix#L118). Should it be set as the default on systemd-incompatible platforms instead of `libudev-zero`?

See the following:
- https://github.com/NixOS/nixpkgs/pull/264163
- https://github.com/NixOS/nixpkgs/pull/261798
```

### Notify maintainers

@flokli @kloenk

@blitz Also relevant

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402126
