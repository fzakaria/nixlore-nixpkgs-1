From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.diagrams: missing png images
Date: Mon, 12 May 2025 18:13:05 +0000
Message-ID: <406527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406527
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This package includes almost 2000 PNG images in a `resources` directory as part of its regular usage for creating diagrams from code.

The images are missing when the package is built with more recent versions of poetry.

### Steps to reproduce

1. Create a nix-shell expression defining a python3 environment with the diagrams package:
```nix
{ pkgs ? import <nixpkgs> {}
}:

let
  python = pkgs.python3;
  pythonWithProjectPackages = (python.withPackages (ps: with ps; [
    diagrams
  ]));
in
  pkgs.mkShell {
    buildInputs = with pkgs; [
      pythonWithProjectPackages

      # keep this line if you use bash
      bashInteractive
    ];

    PYTHONPATH="$PYTHONPATH:.";

    shellHook = ''
      ln --force --no-target-directory --symbolic "${pythonWithProjectPackages}/bin/python" python
    '';
}
```
2. Enter the environment using a suitably recent nixpkgs revision, such as `c94b30965daf430d098c104dc4238f0d8d526b41`
3. `nix-shell -I nixpkgs=. diagrams-shell.nix`
4. Try to generate a basic diagram. e.g.: 'simple.py'
```python
from diagrams import Diagram
from diagrams.aws.compute import EC2

with Diagram("Simple-Diagram", show=False):
    EC2("web")
```
5. `./python simple.py`
6. View the resulting PNG image: 'simple-diagram.png'
7. It will appear without the EC2 icon with text like this:

![Image](https://github.com/user-attachments/assets/8df666a6-bac1-48e3-a63f-f7ee53739702)

8. It should appear like this:

![Image](https://github.com/user-attachments/assets/6efc404d-7d81-4e11-83ca-4cc37c56e3d5)

### Expected behaviour

This package should include PNG images under 'resources'

### Screenshots

See above.

### Relevant log output

not applicable

### Additional context

Upstream is notified. See https://github.com/mingrammer/diagrams/pull/1128

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.120, NixOS, 24.11 (Vicuna), 24.11.20241216.3945713`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/406527
