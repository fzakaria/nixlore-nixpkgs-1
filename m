From: "John Muchovej" <jmuchovej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch(`julia-modules`): add `pythonSupport` for optional Python
Date: Thu, 11 Jun 2026 16:05:29 +0000
Message-ID: <530775.patch.829ba570a4c9@nixpkgs.nixlore.dev>
In-Reply-To: <530775@nixpkgs.nixlore.dev>
References: <530775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530775/commits/829ba570a4c95ce27f2fb18149a997750fd8e0b6
X-GitHub-Login: jmuchovej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia.withPackages` unconditionally wraps the resulting Julia with a
full `python3` (via `PYTHON{,HOME,PATH}`) -- so that packages bridging
to Python (e.g., `PyCall`, `PythonCall`, `CondaPkg`, etc.) find the
interpreter at runtime.

For common cases of pure-Julia closures, this is dead weight. e.g., on
Darwin, this is especially true: `python3`'s runtime closure pulls in
the Apple SDK plus `clang`/`llvm` toolchains (~1.3GB), via the compiler
reference kept in Python's `sysconfig`. For example,
`julia-bin.withPackages [ "JuliaFormatter" ]` is ~2.4GB on
`aarch64-darwin`, of which ~1.3GB is reachable *only* through the Python
wrapper. (`nix why-depends --all` shows a single edge: `env ->
julia-wrapped -> python3`.) The depot itself (in this instance) is
Python-free at runtime.

Since auto-detecting "needs no Python" could result in silent breakages
(including for transitive users), I opted for an explicit flag. (e.g.,
consider that `extraPythonPackages` only covers packages needing *extra*
`pip` deps (`matplotlib`, `sympy`, `xlrd`, etc.) – anyone using
`PyCall`/`PythonCall` still requires an interpreter even though it could
yield an empty list.

The explicit, overridable, `pythonSupport` defaults to `true` to retain
existing behavior, but if a downstream knows their closure doesn't need
Python, they can now opt-out:

```nix
julia.withPackages.override { pythonSupport = false; } [
"JuliaFormatter" ];
```

This is partially driven by what I discovered while trying to submit
https://github.com/numtide/treefmt-nix/pull/515.

Also documents `pythonSupport` in the `julia.withPackages` arguments
section of the manual.

Assisted-by: Claude Opus 4.8 via Claude Code
---
 doc/languages-frameworks/julia.section.md  | 7 +++++++
 pkgs/development/julia-modules/default.nix | 8 +++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
index cd247a533fef..bf817b5a767e 100644
--- a/doc/languages-frameworks/julia.section.md
+++ b/doc/languages-frameworks/julia.section.md
@@ -79,3 +79,10 @@ nix-shell -p 'julia.withPackages ["Plots"]' --run julia
   your precompiled files if they were compiled on a different machine.
   A good option to provide wide compatibility is to set this to `"generic"`, although this may reduce performance.
   You can also set a semicolon-separated list of multiple different targets. See the Julia documentation for details.
+
+* `pythonSupport`: Whether to wrap Julia with a Nixpkgs Python interpreter (`PYTHON`, `PYTHONHOME` and `PYTHONPATH`), so that packages that bridge to Python (`PyCall`, `PythonCall`, `CondaPkg`, etc.) find it at runtime.
+
+  Setting this to `false` drops Python from the environment's runtime closure, which can save a lot of space (especially on Darwin) when none of your packages need Python.
+  Packages that call into Python will fail at runtime if you disable it.
+
+  Default: `true`
diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 85ba1c5eb7eb..451e9817495b 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -30,6 +30,7 @@
   makeWrapperArgs ? "",
   packageOverrides ? { },
   precompile ? true,
+  pythonSupport ? true,
   setDefaultDepot ? true,
 }:
 
@@ -67,9 +68,10 @@ let
         makeWrapper ${julia}/bin/julia $out/bin/julia \
           --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLibs}" \
           --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf \
-          --set PYTHONHOME "${pythonToUse}" \
-          --prefix PYTHONPATH : "${pythonToUse}/${pythonToUse.sitePackages}" \
-          --set PYTHON ${pythonToUse}/bin/python $makeWrapperArgs \
+          ${lib.optionalString pythonSupport ''--set PYTHONHOME "${pythonToUse}"''} \
+          ${lib.optionalString pythonSupport ''--prefix PYTHONPATH : "${pythonToUse}/${pythonToUse.sitePackages}"''} \
+          ${lib.optionalString pythonSupport "--set PYTHON ${pythonToUse}/bin/python"} \
+          $makeWrapperArgs \
           --set JULIA_CONDAPKG_OFFLINE yes \
           --set JULIA_CONDAPKG_BACKEND Null \
           --set JULIA_PYTHONCALL_EXE "@PyCall"
