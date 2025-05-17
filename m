From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval: allow configuration of the system to eval attrpaths on
Date: Sat, 17 May 2025 16:41:32 +0000
Message-ID: <408047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we recently changed our workflows to use ARM runners in #405943, we introduced a small regression: Because the `attrpaths` part of the eval workflow always collects attrpaths for the **current system**, we switched from collecting x86_64-linux attrpaths to collecting aarch64-linux ones. This means that any attrpath that is available on x86_64-linux, but not on aarch64-linux, is not evaluated anymore in CI.

The previous behavior of collecting attrpaths for x86_64-linux only and then evaluating them on all supported systems is what hydra does. But instead of reverting to that, this change improves the situation and always collects attrpaths for the system that is going to be evaluated. This is only possible, because we did #406266. With the new behavior, we will eval attrpaths that are only available on non-x86_64-linux systems, too - so a clear improvement.

This is a change by @winterqt that comes out of #406825:

> Right now, there are some paths that don't even get exposed to certain systems (notably Darwin, but some outliers exist for Linux such as the Darwin-specific Hackage overlay) for one reason or another, usually because of assertions like `stdenv.isLinux`. To catch these scenarios, this change implements a way to specify the system to evaluate attrpaths on, and makes it default to the system that we're evaluating outpaths for.

I'm just opening this as a separate PR to fix the regression sooner than later - and to get a better idea of which rebuilds are caused by this change and which rebuilds are caused by other changes in #406825.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/408047
base-commit: da6638f676b5168d88bda6e0f1f294da6951fee7
