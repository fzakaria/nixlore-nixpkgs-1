From: "growler" <growler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vectorcode: fails to start bundled chromadb
Date: Wed, 11 Jun 2025 06:45:59 +0000
Message-ID: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

vectorcode fails to start buhdled chromadb with the following error message:

```
Error while finding module specification for 'chromadb.cli.cli' (ModuleNotFoundError: No module named 'chromadb')
```

This happens because it [starts a new process ](https://github.com/Davidyz/VectorCode/blob/4e96ad3f4f9342421369a8e02f0d94d51825fa51/src/vectorcode/common.py#L91) using `sys.executable`. The new process does not inherit the internal `sys.path` initialized by the wrapper and therefore knows nothing about the location of the chromadb module. 

### Steps to reproduce

1. Add vectorcode as a home manager package
2. Run `vectorcode ls`

### Expected behaviour

vectorcode should start the bundled chromadb without error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Surprisingly it works in a devshell because the devshell sets up the PYTHONPATH environment variable with chromadb along with all its dependencies.

I guess the best approach to fix would be to patch the vectorcode to launch chromadb wrapper instead of calling the cli.cli module directly. 

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/g2blcjx71rx6h97ras4z753xb2m0vqm6-nixpkgs/nixpkgs`
 ```

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/415770
