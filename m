From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pyscard 2.1.1
Date: Fri, 01 Nov 2024 12:41:28 +0000
Message-ID: <352863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352863
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be fixed by #352828

### Steps To Reproduce

Steps to reproduce the behavior:
1. have `yubikey-manager` in your `environment.systemPackages`
2. observe it fail because `nix/store/psjyl4xqizd0xhxb06z3ms4gdd4kyr02-python3.12-pyscard-2.1.1.drv` fails

### Build log

```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...
/nix/store/nxgx33hs40fc9qrrn3y9g4wv0db8pmhy-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
running egg_info
creating pyscard.egg-info
writing pyscard.egg-info/PKG-INFO
writing dependency_links to pyscard.egg-info/dependency_links.txt
writing requirements to pyscard.egg-info/requires.txt
writing top-level names to pyscard.egg-info/top_level.txt
writing manifest file 'pyscard.egg-info/SOURCES.txt'
reading manifest file 'pyscard.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.html' under directory 'smartcard/doc'
warning: no files found matching '*.css' under directory 'smartcard/doc'
warning: no files found matching '*.js' under directory 'smartcard/doc'
warning: no files found matching '*.txt' under directory 'smartcard/doc'
adding license file 'LICENSE'
writing manifest file 'pyscard.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        swig
```

### Additional context



### Notify maintainers



### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
```
but I'm trying to rebuild after a `nix flake update`, where the nixpkgs rev is `20499cc102964a175b595bd459f447d25abd6130`, from `nixos-unstable-small`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352863
