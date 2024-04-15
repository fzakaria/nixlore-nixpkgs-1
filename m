From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python3Packages.cppyy
Date: Mon, 15 Apr 2024 08:21:13 +0000
Message-ID: <304215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304215
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

"Dynamic" Python-C++ bindings, allowing e.g. to instantiate C++ templates from Python

**Metadata**

* homepage URL: https://cppyy.readthedocs.io/en/latest/
* source URL: https://github.com/wlav/cppyy
* license: https://github.com/wlav/cppyy/blob/master/LICENSE.txt
* platforms: unix or all

The complicated part is managing their cling bindings, which  are
- susceptible to vendoring (???) parts of llvm: https://github.com/wlav/cppyy-backend/blob/4205d5e270b2ead6a6358895a637b8908ebbce57/cling/src/CMakeLists.txt#L24
- and downloading others:
  - https://github.com/wlav/cppyy-backend/blob/1a5daca5d02c99d80497df3846c7fe1c9006ee5d/cling/create_src_directory.py#L91-L96
  - https://github.com/wlav/cppyy-backend/blob/1a5daca5d02c99d80497df3846c7fe1c9006ee5d/cling/src/CMakeLists.txt#L242

In total, this is likely about four extra derivations:

- [`python3Packages.cppyy-cling`](https://github.com/wlav/cppyy-backend/tree/1a5daca5d02c99d80497df3846c7fe1c9006ee5d/cling)
- [`python3Packages.cppyy-backend`](https://github.com/wlav/cppyy-backend/tree/1a5daca5d02c99d80497df3846c7fe1c9006ee5d/clingwrapper)
- [`python3Packages.cpycppyy`](https://github.com/wlav/CPyCppyy)
- [`python3Packages.cppyy`](https://github.com/wlav/cppyy)

Cf. https://cppyy.readthedocs.io/en/latest/repositories.html#building-from-source

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304215
