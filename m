From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils+patchelf: Upcoming incompatibility that already affects Fedora
Date: Thu, 05 Dec 2024 21:53:48 +0000
Message-ID: <362211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362211
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Patch [bf6d7087de0a7351fd1dfd5f41522a7f4f576180 to binutils](https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=bf6d7087de0a7351fd1dfd5f41522a7f4f576180), applied to binutils 2.43.50, exposes a bad assumption in patchelf.

Binaries linked with this version of binutils crash when their rpath is modified with patchelf.

## Steps To Reproduce

Steps to reproduce the behavior:

Ensure that the BFD linker has the referenced patch applied.

```
g++ -o hello hello.cpp
./hello
Hello, World!
patchelf --set-rpath '/usr/lib' ./hello # Any path fails
./hello
Segmentation fault (core dumped)
```

## Expected behavior

Non-crashing binaries. The binutils maintainers have stated that they intend to keep this section re-order if possible, as it allows gdb to give more useful information when analyzing core dumps. (And there's not much activity on the patchelf bug tracker 😬 )

## Screenshots

N/A

## Additional context

https://bugzilla.redhat.com/show_bug.cgi?id=2319341
https://bugzilla.redhat.com/show_bug.cgi?id=2321588
https://github.com/NixOS/patchelf/issues/568
https://github.com/microsoft/vcpkg/issues/41576
https://github.com/LadybirdBrowser/ladybird/issues/2149

## Metadata

N/A

## Notify maintainers

@ericson2314 @lovesegfault 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362211
