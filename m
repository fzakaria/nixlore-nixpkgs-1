From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.streamLayeredImage: missing meta.mainProgram
Date: Fri, 28 Feb 2025 14:20:43 +0000
Message-ID: <385808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385808
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Derivations built with `dockerTools.streamLayeredImage` can't use `lib.getExe`.

### Steps to reproduce
```nix
# flake.nix
{
  outputs = {nixpkgs, ...}: let
    streamer = nixpkgs.legacyPackages.x86_64-linux.dockerTools.streamLayeredImage {
      name = "hello";
      contents = [nixpkgs.legacyPackages.x86_64-linux.hello];
      config = {
        Cmd = ["hello"];
      };
    };
  in {
    apps.x86_64-linux.image = {
      type = "app";
      program = nixpkgs.lib.getExe streamer;
    };
  };
}
```
flake.lock
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1740463929,
        "narHash": "sha256-4Xhu/3aUdCKeLfdteEHMegx5ooKQvwPHNkOgNCXQrvc=",
        "path": "/nix/store/lb6ypkpf38qsd0p4gc5nqvb97s2brh5h-source",
        "rev": "5d7db4668d7a0c6cc5fc8cf6ef33b008b2b1ed8b",
        "type": "path"
      },
      "original": {
        "id": "nixpkgs",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
Now try it:
```bash
nix run .#image
```
### Expected behaviour

The output is just a script, so `lib.getExe` should get it without problem.

### Screenshots

_No response_

### Relevant log output
```console
evaluation warning: getExe: Package stream-hello does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
error: unable to execute '/nix/store/vly9cg2wfbr4z0phhgiix466wf1danan-stream-hello/bin/stream-hello': Not a directory
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 24.11 (Vicuna), 24.11.20250225.5d7db46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/lb6ypkpf38qsd0p4gc5nqvb97s2brh5h-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385808
