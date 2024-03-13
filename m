From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use of `deferredModule` leads to incomplete documentation
Date: Wed, 13 Mar 2024 19:27:19 +0000
Message-ID: <295690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295690
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A deferred module is one that is yet to be made part of an actual configuration (ie `submodule` or `evalModules`).
While it is possible to specify statically known modules in `deferredModuleWith`, for the purpose of adding documentation, this is only feasible when such a module is also meant to be part of the actual deferred module value.
It is not currently possible to specify a module solely for the purpose of documentation, without affecting usages of the module.

### Steps To Reproduce

Design a module system application that relies on the user specifying a deferred module U.
This deferred module will be combined with "hardcoded" options in module H provided by the module system application.
However, U is also exposed as a flake attribute.
As a consequence, it may be loaded in a different version of the module system application, which adds a compatible but not identical module H2.
A configuration with U, H and H2 will be evaluated. H and H2 are not deduplicated because they exist at distinct file system paths, yet they declare the same options. This evaluation will fail with an error about conflicting options in H and H2.
Loading module H was not desired, so it should not have been added to `staticModules`.
We now lose the generated documentation for H (and H2 for that matter).

### Workarounds

- Use `example`, `description` on the option to describe the expected options.
  - This gets messy for large sets of options
- Generate a separate page for these options and link to it.
  - This could be a bit surprising and tends to require some ad hoc build code

### Proposed behavior

Maybe add `documentationModules` parameter, used for documentation, just like `staticModules`, but *only* for documentation and not for actual, normal evaluation.

### Additional context

- https://github.com/srid/haskell-flake/issues/272

### Notify maintainers

@roberth @infinisil 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295690
