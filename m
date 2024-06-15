From: "catleeball" <catleeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python-ffmpeg
Date: Sat, 15 Jun 2024 21:56:45 +0000
Message-ID: <320143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320143
X-GitHub-Login: catleeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From its github:

> A python binding for FFmpeg which provides sync and async APIs

**Metadata**

* homepage URL: https://python-ffmpeg.readthedocs.io/en/latest/
* source URL: https://github.com/jonghwanhyeon/python-ffmpeg
* license: MIT
* platforms: Linux

**Notes**

Note that ffmpeg is a runtime dependency, but isn't needed to build the package.

With ffmpeg installed globally in my `/etc/nixos/configuration.nix`, I checked and was able to run it using a pretty simple nix shell that installs it from pip if that's helpful:
```
let
  pkgs = import <nixpkgs> {};
  pythonPackages = pkgs.python3Packages;
in
pkgs.mkShell rec {
  venvDir = "./.venv";
  buildInputs = with pythonPackages; [
    python
    venvShellHook
  ];

  postVenvCreation = ''
    unset SOURCE_DATE_EPOCH
    pip install python-ffmpeg
  '';

  postShellHook = ''
    unset SOURCE_DATE_EPOCH
  '';
}
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320143
