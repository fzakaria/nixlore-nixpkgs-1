From: "Fractal-Tess" <Fractal-Tess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher: Namespace WebKit2 not available for version 4.0
Date: Wed, 21 May 2025 05:24:11 +0000
Message-ID: <409289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409289
X-GitHub-Login: Fractal-Tess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Ulauncher seems to have introduced a bug when upgrading webkitgtk from v4.0 to v4.1 in #398999.

I fixed this locally by creating an overlay with webkitgtk_4_0 which made my ulauncher instance able to launch, otherwise without patches on my side I was getting the error in the log section.

### Steps to reproduce

Install ulauncher from the unstable channel.

Here is my lock
```
      "locked": {
        "lastModified": 1747542820,
        "narHash": "sha256-GaOZntlJ6gPPbbkTLjbd8BMWaDYafhuuYRNrxCGnPJw=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "292fa7d4f6519c074f0a50394dbbe69859bb6043",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
```
### Expected behaviour

The ulauncher application to launch normally

### Screenshots

_No response_

### Relevant log output
```console
 ulauncher
Traceback (most recent call last):
  File "/nix/store/9ij579zc8m4qaic01s9bvhh0gqnlfr96-ulauncher-5.15.7/bin/..ulauncher-wrapped-wrapped", line 28, in <module>
    from ulauncher.main import main
  File "/nix/store/9ij579zc8m4qaic01s9bvhh0gqnlfr96-ulauncher-5.15.7/lib/python3.12/site-packages/ulauncher/main.py", line 25, in <module>
    from ulauncher.ui.windows.UlauncherWindow import UlauncherWindow
  File "/nix/store/9ij579zc8m4qaic01s9bvhh0gqnlfr96-ulauncher-5.15.7/lib/python3.12/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 41, in <module>
    from ulauncher.ui.windows.PreferencesUlauncherDialog import PreferencesUlauncherDialog
  File "/nix/store/9ij579zc8m4qaic01s9bvhh0gqnlfr96-ulauncher-5.15.7/lib/python3.12/site-packages/ulauncher/ui/windows/PreferencesUlauncherDialog.py", line 15, in <module>
    gi.require_version('WebKit2', '4.0')
  File "/nix/store/ilv42r00ync74la8si2kh6vd7rpwbdn5-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 125, in require_version
    raise ValueError('Namespace %s not available for version %s' %
ValueError: Namespace WebKit2 not available for version 4.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source`

### Notify maintainers

@aaronjanse @SebTM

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409289
