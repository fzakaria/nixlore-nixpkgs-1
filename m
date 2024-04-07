From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.toPythonApplication: should "remove" propagatedBuildInputs
Date: Sun, 07 Apr 2024 15:34:35 +0000
Message-ID: <302376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302376
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some members of `python3Packages` expose both python "packages" (importable "modules" under a `.../site-packages/` prefix) and run-able executables. The latter are often additionally exposed in the top-level `pkgs`, e.g. as https://github.com/NixOS/nixpkgs/blob/a20f661a2c04c550c234f262e92526b5d0d89b3f/pkgs/top-level/all-packages.nix#L24705: `sphinx = with python3Packages; toPythonApplication sphinx`.

So far as `python3Packages` use `nix-support/propagated-build-inputs` to pin a package's python dependencies and compose python environments, `toPythonApplication` would need to perform some kind of surgery on its arguments so as to prevent such "applications" from contaminating environments they're used in. This includes but isn't limited to the leaking of the python interpreter into `PATH`s of devShells and derivations. See a real world leakage example: https://github.com/openvinotoolkit/openvino/issues/23668

#### Purely hypothetical solutions

The way to eliminate the problem at the root is probably https://github.com/NixOS/nixpkgs/pull/271597 and https://github.com/adisbladis/nixpkgs/commit/5de9bf8516650b9d5bedf2a858621a399d3a83c8.

Temporary solutions might be along the lines of:

- Forcefully separating executables into their own (`"bin"`) output
  - E.g. `toPythonApplication = p: p.override ...`
  - Or `toPythonApplication = p: assert builtins.elem "bin" p.outputs; ...`
- Making `toPythonApplication` a wrapper for the input (e.g. collecting symlinks to `bin/*`)

### Steps To Reproduce

#### Low-level
```
❯ nix build github:NixOS/nixpkgs/nixos-23.11#sphinx
❯ cat result/nix-support/propagated-build-inputs 
... y0larh2y1fsv73rxi5irflagmxi6cri2-python3.11-packaging-23.1 ... /nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8
```
#### High-level
```
❯ nix build -f - << \EOF
with import (builtins.getFlake "github:NixOS/nixpkgs/nixos-23.11") { };

runCommand "test-to-python-application" { nativeBuildInputs = [ sphinx which ]; } ''
  which python && echo "Python interpreter leaked from a 'toPythonApplication' package" >&2 && exit 1
''
EOF
error: builder for '/nix/store/5zxy183053mcgibdjnglg347qi1wr565-test-to-python-application.drv' failed with exit code 1;
       last 2 log lines:
       > /nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/bin/python
       > Python interpreter leaked from a 'toPythonApplication' package
       For full logs, run 'nix log /nix/store/5zxy183053mcgibdjnglg347qi1wr565-test-to-python-application.drv'.
```
### Expected behavior

A `toPythonApplication` package only exposes the executables. Python scripts are exposed as wrappers aware all of the required python dependencies, but the dependencies aren't discoverable

### Additional context
Add any other context about the problem here.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/302376
