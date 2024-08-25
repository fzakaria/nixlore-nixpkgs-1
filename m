From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonRuntimeDepsCheckHook fails on non PEP-440 compliant builder kernel versions
Date: Sun, 25 Aug 2024 09:39:47 +0000
Message-ID: <337209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337209
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Builds that use a `platform_release` marker fails on some systems:
```
       last 10 log lines:
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/mi72s33raf3kf07jyjg0grm759yjbgx3-python3.12-packaging-24.1/lib/python3.12/site-packages/packaging/specifiers.py", line 552, in contains
       >     normalized_item = _coerce_version(item)
       >                       ^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/mi72s33raf3kf07jyjg0grm759yjbgx3-python3.12-packaging-24.1/lib/python3.12/site-packages/packaging/specifiers.py", line 28, in _coerce_version
       >     version = Version(version)
       >               ^^^^^^^^^^^^^^^^
       >   File "/nix/store/mi72s33raf3kf07jyjg0grm759yjbgx3-python3.12-packaging-24.1/lib/python3.12/site-packages/packaging/version.py", line 202, in __init__
       >     raise InvalidVersion(f"Invalid version: '{version}'")
       > packaging.version.InvalidVersion: Invalid version: '6.5.0-1025-azure'
```


The code that triggers it is:
``` python
    if requirement.marker and not requirement.marker.evaluate():
        # ignore requirements with incompatible markers
        return True
```

Which internally gets a kernel version to compare the `platform_release` PEP-508 environment marker from the Python packaging module.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run a Python build with a `platform_release` marker on a kernel version that `packaging.Version` fails to parse

### Expected behavior
Builds should not be affected by the kernel version on the builder.
`platform_release` and `platform_version` should be scrubbed from environment.

### Additional context
Upstream packaging bug: https://github.com/pypa/packaging/issues/774

Failing build: https://github.com/adisbladis/uv2nix/actions/runs/10545502596/job/29215801487

### Notify maintainers
@mweinelt 
@FRidh 


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337209
