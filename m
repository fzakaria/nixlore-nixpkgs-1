From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `mutool -v` fails on Darwin
Date: Tue, 12 Dec 2023 04:47:13 +0000
Message-ID: <273711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```console
$ mutool -v
dyld[36604]: Library not loaded: build/shared-release/libmupdf.dylib
  Referenced from: <A9E5344D-4608-38EF-8FCF-9F3FFD530711> /nix/store/b8qsxwrqsysmg62b42g4l0q2q1sybj9h-mupdf-1.23.6-bin/bin/mutool
  Reason: tried: 'build/shared-release/libmupdf.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSbuild/shared-release/libmupdf.dylib' (no such file), 'build/shared-release/libmupdf.dylib' (no such file), '/usr/local/lib/libmupdf.dylib' (no such file), '/usr/lib/libmupdf.dylib' (no such file, not in dyld cache)
```
### Steps To Reproduce
Run `git checkout b576bc2 && nix-build -A mupdf && ./result-bin/bin/mutool -v`.

### Notify maintainers
@vrthra @fpletz @lilyinstarlight

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/2blpc1wdp6y5pncfmi3iqyz8d235jn45-plh9qjk66d6f8pibcybj33cppyvz48in-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273711
