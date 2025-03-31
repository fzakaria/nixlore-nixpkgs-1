From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnuradioPackages.osmosdr: osmosdr does not integrate into gnuradio - gnuradio-companion is not aware of osmosdr
Date: Mon, 31 Mar 2025 18:00:20 +0000
Message-ID: <394970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394970
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

My expectation is that the osmosdr blocks become available in gnuradio after the osmosdr package is installed. That is not the case.

### Steps to reproduce

Install with home-manager:
```
  home.packages = [
    # ...
    pkgs.gnuradio
    pkgs.gnuradioPackages.osmosdr
  ];

```
Excecute the gnuradio-companion:
```
$ gnuradio-companion
<<< Welcome to GNU Radio Companion 3.10.12.0 >>>

Block paths:
	/home/peter/.local/state/gnuradio
	/nix/store/i988hkswyry9srpy6m1i98salvgdhir8-gnuradio-3.10.12.0/share/gnuradio/grc/blocks
```
In the gnuradio-companion the "osmosdr blocks" are not available.
They become available when manually copied:
```
cp -r /nix/store/z46l26nzzn2ddfkd16l1vxxwz0wy7xi5-gr-osmosdr-0.2.6/share/gnuradio/grc/blocks/ /home/peter/.local/state/gnuradio
```
After that a test circuit could be constructed and compiled. But then the execution fails:
```
Generating: "/home/peter/.local/state/gnuradio/test.py"

Executing: /nix/store/w7mzni7dav14mxkv8kvpfd3g2ks574sx-python3-3.11.11-env/bin/python3.11 -u /home/peter/.local/state/gnuradio/test.py

Traceback (most recent call last):
  File "/home/peter/.local/state/gnuradio/test.py", line 22, in <module>
    import osmosdr
ModuleNotFoundError: No module named 'osmosdr'

>>> Done (return code 1)
```
### Expected behaviour

The osmosdr blocks should be available and working right after packet installation.

### Screenshots

**

![Image](https://github.com/user-attachments/assets/4737c40c-741d-44d9-ac56-b421008d9108)

**

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05beta772522.1e5b653dff12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/394970
