From: "wi11-holdsworth" <wi11-holdsworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtg: ModuleNotFoundError: No module named 'imp'
Date: Thu, 08 May 2025 11:57:06 +0000
Message-ID: <405210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405210
X-GitHub-Login: wi11-holdsworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

GTG 0.6 requires [imp](https://docs.python.org/3.11/library/imp.html) which was deprecated in python 3.12. It has since been replaced with [importlib](https://github.com/getting-things-gnome/gtg/commit/568a00a3296d12cf3b2846c59bc99d13ecba7d47) but a  [release](https://github.com/getting-things-gnome/gtg/issues/737) containing this commit is yet to be finalised.

### Steps to reproduce

`$ gtg`

### Expected behaviour

The program launches with no runtime errors.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/dp712q56xj4gnfc4rbkj90hmwn2m8xir-gtg-0.6/bin/..gtg-wrapped-wrapped", line 87, in <module>
    from GTG.gtk.application import Application
  File "/nix/store/dp712q56xj4gnfc4rbkj90hmwn2m8xir-gtg-0.6/lib/python3.12/site-packages/GTG/gtk/application.py", line 30, in <module>
    from GTG.gtk.editor.editor import TaskEditor
  File "/nix/store/dp712q56xj4gnfc4rbkj90hmwn2m8xir-gtg-0.6/lib/python3.12/site-packages/GTG/gtk/editor/editor.py", line 36, in <module>
    from GTG.core.plugins.engine import PluginEngine
  File "/nix/store/dp712q56xj4gnfc4rbkj90hmwn2m8xir-gtg-0.6/lib/python3.12/site-packages/GTG/core/plugins/engine.py", line 18, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 25.05 (Warbler), 25.05.20250501.f02fddb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source`

### Notify maintainers

@oyren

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405210
