From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.scalene
Date: Mon, 19 Aug 2024 18:53:41 +0000
Message-ID: <335882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335882
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python312Packages.scalene*

### Build log
```
* Getting build dependencies for wheel...
running egg_info
make vendor-deps
make: Nothing to be done for 'vendor-deps'.
writing scalene.egg-info/PKG-INFO
writing dependency_links to scalene.egg-info/dependency_links.txt
writing entry points to scalene.egg-info/entry_points.txt
writing requirements to scalene.egg-info/requires.txt
writing top-level names to scalene.egg-info/top_level.txt
reading manifest file 'scalene.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'vendor/Heap-Layers/.git'
no previously-included directories found matching 'vendor/printf/.git'
warning: no previously-included files found matching 'scalene/old/*'
adding license file 'LICENSE'
writing manifest file 'scalene.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        setuptools<71.0,>=65.5.1
```
### Additional context
Per https://github.com/pypa/setuptools/issues/4483, this failure is intentional due to some behaviour changes in setuptools. I'm not completely familiar with the change or setuptools overall, but the gist seems to be that setuptools now "prefers installed dependencies over vendored ones", whatever that means in this case.

### Notify maintainers

@sarahec

### Metadata

fails on `master` (5963d2a4088941cb88a1d40058443c2ef1473e69)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335882
