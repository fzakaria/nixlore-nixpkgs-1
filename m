From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libglvnd doesn't work when using from programs built with sanitizers
Date: Sat, 10 Feb 2024 12:57:50 +0000
Message-ID: <287763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287763
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is related to https://github.com/google/sanitizers/issues/1219 and https://github.com/llvm/llvm-project/issues/28164

Essentially when not using sanitizers, libglvnd calls `dlopen`, and libglvnd has rpath set, so everything is fine, libGLX_mesa or whatever is loaded correctly. However, if sanitizer is enabled, it intercepts `dlopen`. Because libasan doesn't have rpath set, it cannot find the opengl drivers.

It's unlikely this can be solved on NixOS' side. I am opening this issue in case others have the same problem, and maybe tracking upstream progress. Will close if this is inappropriate.

### Notify maintainers

@primeos (libglvnd)
@Synthetica9 @vcunat @Ericson2314 (gcc, because of sanitizers)
@dtzWill @lovek323 @alyssais @RaitoBezarius @rrbutani @sternenseemann (compiler-rt, because of sanitizers)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287763
