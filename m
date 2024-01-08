From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Is explicit `pythonImportsCheckHook` desirable?
Date: Mon, 08 Jan 2024 19:55:38 +0000
Message-ID: <279667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279667
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Documentation says that

```
#### Setup hooks {#setup-hooks}

  The following are setup hooks specifically for Python packages. Most of these
  are used in [`buildPythonPackage`](#buildpythonpackage-function).
...
 - `pythonImportsCheckHook` to check whether importing the listed modules works.
```

It is not clear from documentation, but I verified experimentally that yes, `pythonImportsCheckHook` is actually part of `buildPythonPackage` and one can use `pythonImportsCheck` without explicitly adding it to `nativeBuildInputs`. Yet some packages do it anyway:

```
$ git grep pythonImportsCheck
...
pkgs/development/python-modules/sigrok/default.nix:, pythonImportsCheckHook
pkgs/development/python-modules/sigrok/default.nix:    pythonImportsCheckHook
pkgs/development/python-modules/sphinx-hoverxref/default.nix:, pythonImportsCheckHook
pkgs/development/python-modules/sphinx-hoverxref/default.nix:    pythonImportsCheckHook
pkgs/development/python-modules/sphinx-notfound-page/default.nix:, pythonImportsCheckHook
pkgs/development/python-modules/sphinx-notfound-page/default.nix:    pythonImportsCheckHook
pkgs/development/python-modules/sphinx-version-warning/default.nix:, pythonImportsCheckHook
pkgs/development/python-modules/sphinx-version-warning/default.nix:    pythonImportsCheckHook
pkgs/development/python-modules/stringbrewer/default.nix:, pythonImportsCheckHook
pkgs/development/python-modules/stringbrewer/default.nix:    pythonImportsCheckHook
pkgs/development/python-modules/vharfbuzz/default.nix:, pythonImportsCheckHook
pkgs/development/python-modules/vharfbuzz/default.nix:    pythonImportsCheckHook
...
```

So, what is the consensus? What style is preferred?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279667
