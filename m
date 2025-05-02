From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyopengl: Unable to find an OpenGL or GL library
Date: Fri, 02 May 2025 20:16:55 +0000
Message-ID: <403733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403733
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When import `pyopengl`, the following occurs:
```
>>> from OpenGL import GL, GLX
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/j9911b9fcyfai08v7qx0hcj0qs7jzql6-python3-3.12.9-env/lib/python3.12/site-packages/OpenGL/GL/__init__.py", line 4, in <module>
    from OpenGL.GL.VERSION.GL_1_1 import *
  File "/nix/store/j9911b9fcyfai08v7qx0hcj0qs7jzql6-python3-3.12.9-env/lib/python3.12/site-packages/OpenGL/GL/VERSION/GL_1_1.py", line 14, in <module>
    from OpenGL.raw.GL.VERSION.GL_1_1 import *
  File "/nix/store/j9911b9fcyfai08v7qx0hcj0qs7jzql6-python3-3.12.9-env/lib/python3.12/site-packages/OpenGL/raw/GL/VERSION/GL_1_1.py", line 7, in <module>
    from OpenGL.raw.GL import _errors
  File "/nix/store/j9911b9fcyfai08v7qx0hcj0qs7jzql6-python3-3.12.9-env/lib/python3.12/site-packages/OpenGL/raw/GL/_errors.py", line 4, in <module>
    _error_checker = _ErrorChecker( _p, _p.GL.glGetError )
                                        ^^^^^
  File "/nix/store/j9911b9fcyfai08v7qx0hcj0qs7jzql6-python3-3.12.9-env/lib/python3.12/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
            ^^^^^^^^^^^^^^
  File "/nix/store/j9911b9fcyfai08v7qx0hcj0qs7jzql6-python3-3.12.9-env/lib/python3.12/site-packages/OpenGL/platform/glx.py", line 21, in GL
    raise ImportError("Unable to find an OpenGL or GL library")
ImportError: Unable to find an OpenGL or GL library
>>> 
```
### Steps to reproduce

1. `nix-shell -p "python312.withPackages (p: [p.pyopengl])"`
2. `python3.12`
3. `from OpenGL import GL, GLX`

### Expected behaviour

It should import the module content properly

### System metadata
```
[nix-shell:~/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/403733
