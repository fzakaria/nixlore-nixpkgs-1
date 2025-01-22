From: "dereulenspiegel" <dereulenspiegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.linux-builder: Does not start on macOS 15.2
Date: Wed, 22 Jan 2025 19:02:11 +0000
Message-ID: <375907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375907
X-GitHub-Login: dereulenspiegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

After upgrading my mac to macOS 15.2 the linux-builder only crashloops with

```
Creating Nix store image...
Created Nix store image.
Unexpected error in object_property_find_err() at ../qom/object.c:1358:
qemu-system-aarch64: Property 'max-arm-cpu.sme' not found
/nix/store/jr9cxkgsl27k86cbvclc5dn4mbxk723k-create-builder/bin/create-builder: line 14: 93190 Abort trap: 6
```

This seems to happen with other projects using qemu as well. Related issues are:

* https://gitlab.com/qemu-project/qemu/-/issues/2721
* https://gitlab.com/qemu-project/qemu/-/issues/2665

A possible fix would be to replace the `-cpu` flag with `cortex-a57` and set `highmem=off` in the machine flag, but that is probably not an accepted long term solution

### Steps to reproduce

* Setup nix-darwin on a machine with macOS 15.2
* set `nix.linux-builder.enable = true;`
* see the machine crashloop in the generated logs

### Expected behaviour

darwin.linux-builder does not crashloop

### Screenshots

_No response_

### Relevant log output

```console
Creating Nix store image...
Created Nix store image.
Unexpected error in object_property_find_err() at ../qom/object.c:1358:
qemu-system-aarch64: Property 'max-arm-cpu.sme' not found
/nix/store/jr9cxkgsl27k86cbvclc5dn4mbxk723k-create-builder/bin/create-builder: line 14: 93190 Abort trap: 6
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/4ji652xsm31f5h2xyq2xclk8mpxfalfj-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@NixOS/darwin-core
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
GitHub: https://github.com/NixOS/nixpkgs/issues/375907
