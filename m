From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `patchShebangs` should error when unable to patch a shebang
Date: Thu, 15 Feb 2024 16:45:22 +0000
Message-ID: <289101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289101
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I just spent many hours tracking down a bug in which I was using `patchShebang` to, well, patch some shebangs but they were silently remaining unpatched thanks to a dependency being missing from `nativeBuildInputs`. IMHO silently failing is a foot-gun, and should be avoided.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try calling `patchShebangs` on a file with a `#!/usr/bin/env python` shebang, but without `python` in `nativeBuildInputs`.

### Expected behavior
`patchShebang` to error out when reaching a shebang it doesn't know how to patch.

### Screenshots
n/a

### Additional context
Found in the context of https://github.com/NixOS/nixpkgs/pull/288857.

### Notify maintainers

### Metadata
n/a

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289101
