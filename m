From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failures: python3Packages.{osqp,cvxpy,jaxopt,qutip,scs} after scipy 1.12 update
Date: Sat, 27 Jan 2024 18:03:49 +0000
Message-ID: <284308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Build log

scs is unit tests failing only on linux, osqp unit tests fails on both darwin and linux

https://hydra.nixos.org/build/247560486
https://hydra.nixos.org/build/247673283

### Additional context

scipy update from 1.11.14 -> scipy 1.12 caused above failures. downgrading scipy back to 1.11.14 and unit tests pass. opened issues:

- https://github.com/osqp/osqp-python/issues/121
- https://github.com/bodono/scs-python/issues/81
- https://github.com/cvxpy/cvxpy/issues/2341
- https://github.com/google/jaxopt/issues/577
- https://github.com/qutip/qutip/issues/2316

failures on osqp look significant -- large mismatches but apparently is the result of changes to [random matrix generation](https://github.com/osqp/osqp-python/issues/121#issuecomment-1925563879)

fixes:
- https://github.com/bodono/scs-python/pull/82
- https://github.com/cvxpy/cvxpy/pull/2343

nixpkgs updates:
- https://github.com/NixOS/nixpkgs/pull/284299
- https://github.com/NixOS/nixpkgs/pull/286237

### Notify maintainers
@FRidh @doronbehar @drewrisinger

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284308
