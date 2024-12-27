From: "elopez" <elopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: z3
Date: Fri, 27 Dec 2024 13:16:14 +0000
Message-ID: <368543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368543
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build Z3 on darwin: `nix build #legacyPackages.z3` on `nixpkgs 16e046229f3b4f53257973a5532bcbb72457d2f2`

## Build log

Build Log
```text
error: builder for '/nix/store/pqpa53lbgzinil8gdv8m7qwbvdhj0ypm-z3-4.8.17.drv' failed with exit code 2;
       last 25 log lines:
       > src/nlsat/nlsat_evaluator.cpp
       > src/nlsat/nlsat_explain.cpp
       > src/nlsat/nlsat_solver.cpp
       > src/ast/ast_pp_util.cpp
       > src/ast/recfun_decl_plugin.cpp
       > src/ast/reg_decl_plugins.cpp
       > src/math/polynomial/upolynomial_factorization.cpp
       > In file included from ../src/math/lp/nex_creator.cpp:8:
       > In file included from ../src/math/lp/nex_creator.h:12:
       > In file included from ../src/math/lp/nex.h:10:
       > In file included from ../src/math/lp/nla_defs.h:13:
       > ../src/math/lp/column_info.h:50:58: error: no member named 'm_low_bound' in 'column_info<T>'; did you mean 'm_lower_bound'?
       >    50 |             (!m_lower_bound_is_set || m_lower_bound == c.m_low_bound) &&
       >       |                                                          ^~~~~~~~~~~
       >       |                                                          m_lower_bound
       > ../src/math/lp/column_info.h:37:17: note: 'm_lower_bound' declared here
       >    37 |     T           m_lower_bound;
       >       |                 ^
       > src/opt/opt_pareto.cpp
       > src/tactic/fpa/fpa2bv_model_converter.cpp
       > src/tactic/smtlogics/qfufbv_ackr_model_converter.cpp
       > src/tactic/smtlogics/smt_tactic.cpp
       > 1 error generated.
       > make: *** [Makefile:1524: math/lp/nex_creator.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/pqpa53lbgzinil8gdv8m7qwbvdhj0ypm-z3-4.8.17.drv'.
```
## Additional context

Possibly related: https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=281512

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/0z5aw6jjbjq9sqcd03gfa7zkk25nzwgc-source`
```
## Notify maintainers

@thoughtpolice @ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368543
