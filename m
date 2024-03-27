From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python environment with `matplotlib` and `jupyter` causes run-time Qt version conflicts in LXQt desktop environment
Date: Wed, 27 Mar 2024 03:01:34 +0000
Message-ID: <299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299385
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When constructing a python environment wrapper, picking up `matplotlib` and `jupyter`, executing `python3` inside a terminal emulator on LXQt desktop environment, and plotting with `plot()` provided by `matplotlib.pyplot`, MatPlotLib complains
```
Cannot mix incompatible Qt library (5.15.11) with this library (5.15.12)
Aborted (core dumped)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot into a NixOS on commit cf28ee2 `nixos-23.11` branch, where the version of Qt 5 is 5.15.11.
2. Start a graphical session with LXQt desktop environment.
3. Open a terminal emulator (I use Alacritty).
4. Type `lxqt-about --version` and see the Qt version. Mine is
5. `cd` to the Nixpkgs project directory.
6. Check out `nixos-unstable` or `nixos-23.11` (56528ee or later) where the Qt 5 version is 5.15.12 or later.
7. See the Qt 5 version with `nix eval .#qt5.full.name`. The output on my machine is `"qt-full-5.15.12"`.
8. Enter the Python interactive environment by running `nix run --impure --expr "(import ./. { }).python3.withPackages (ps: with ps; [ matplotlib jupyter ])"`.
9. Type `import matplotlib.pyplot as plt` and press enter
10. Type `plt.plot([1, 2, 3], [1, 1, 1])` and press enter

One-liner of the Python execution part:
`nix shell --impure --expr "(import ./. { }).python3.withPackages (ps: with ps; [ matplotlib jupyter ])" -c python3 -c "__import__('matplotlib.pyplot').pyplot.plot([1, 2, 3], [1, 1, 1])"`
(It cannot be replaced with `nix run` due to a Nix bug NixOS/nix#8900.)

### Expected behavior
There should be no error and no abortion. The interactive environment should print something like `[<matplotlib.lines.Line2D object at 0x7fb179f10d50>]` after `plot()`, and show the plot after `plt.show()`. The one-liner should print nothing.

### Screenshots
![Screenshot of the python-interactive-environment-based reproducer](https://github.com/NixOS/nixpkgs/assets/44064051/e5580ab8-9f55-40b3-9ddf-c344ea8cff56)

### Additional context
```console
$ lxqt-about -v
lxqt-about 1.4.0
liblxqt   1.4.0
Qt        5.15.11
```
### Notify maintainers
@lovek323 @veprbl (MatPlotLib maintainers)
@costrouc (author of a Jupyter refactoring commit 6102dd1991e0cd5d3fa0e04ac6934bb90c0ea438)
@FRidh (Python package committer)
@romildo (LXQt maintainer)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/299385
