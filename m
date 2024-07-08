From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.check-manifest: missing runtime dependency on setuptools
Date: Mon, 08 Jul 2024 15:40:35 +0000
Message-ID: <325565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325565
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Python package [check-manifest](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/check-manifest/default.nix#L46) has a [runtime](https://github.com/mgedmin/check-manifest/blob/fc3424c47b3e5f37d5dbdd72eda98497b1ffb6ed/check_manifest.py#L43)-[dependency](https://github.com/mgedmin/check-manifest/blob/f5c7cdbfa56571446b23fa050ed5a67bb7c7a5b3/setup.py#L63) on setuptools that is not reflected in the nix expression.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install check-manifest
2. Run code that invokes any of the methods that use `translate_pattern`
```
Traceback (most recent call last):
  File "/nix/store/hv31qwd035iafm0xjc96dxf6qs91bf1r-devpi-client-7.0.2/bin/.devpi-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/hv31qwd035iafm0xjc96dxf6qs91bf1r-devpi-client-7.0.2/lib/python3.11/site-packages/devpi/main.py", line 42, in main
    hub, method = initmain(argv)
                  ^^^^^^^^^^^^^^
  File "/nix/store/hv31qwd035iafm0xjc96dxf6qs91bf1r-devpi-client-7.0.2/lib/python3.11/site-packages/devpi/main.py", line 54, in initmain
    mod = __import__(mod, None, None, ["__doc__"])
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hv31qwd035iafm0xjc96dxf6qs91bf1r-devpi-client-7.0.2/lib/python3.11/site-packages/devpi/upload.py", line 9, in <module>
    import check_manifest
  File "/nix/store/22rfm3zfgazv7zpdw8aylwd2p7iw4akp-python3.11-check-manifest-0.49/lib/python3.11/site-packages/check_manifest.py", line 43, in <module>
    from setuptools.command.egg_info import translate_pattern
ModuleNotFoundError: No module named 'setuptools'
```
### Notify maintainers
@nlewo

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325565
