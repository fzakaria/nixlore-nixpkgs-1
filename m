From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.systems.equals` is inefficient
Date: Tue, 01 Jul 2025 18:44:14 +0000
Message-ID: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem

The current way that `lib.systems.equals` is implemented needs an expensive to evaluate call to `filterAttrs` and `isFunction` call in the filter for each attribute in the elaborated attribute set: https://github.com/NixOS/nixpkgs/blob/380c95f350aa155906735c5b52b1108f9bf6b463/lib/systems/default.nix#L30-L48

This measurably slows down the bootstrapping and uses 30MB extra memory when compared to the case when this call to `removeFunctions` is memoized in the elaborated attribute set.

# Possible solution

This expensive computation could be memoized like so:

```patch
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -41,11 +41,7 @@ let
     Note that this does not canonicalize the systems, so you'll want to make sure
     both arguments have been `elaborate`-d.
   */
-  equals =
-    let
-      removeFunctions = a: filterAttrs (_: v: !isFunction v) a;
-    in
-    a: b: removeFunctions a == removeFunctions b;
+  equals = a: b: a.__withoutFunctions == b.__withoutFunctions;
 
   /**
     List of all Nix system doubles the nixpkgs flake will expose the package set
@@ -568,7 +564,10 @@ let
     assert foldl (pass: { assertion, message }: if assertion final then pass else throw message) true (
       final.parsed.abi.assertions or [ ]
     );
-    final;
+    let
+      removeFunctions = a: filterAttrs (_: v: !isFunction v) a;
+    in
+    final // { __withoutFunctions = removeFunctions final; };
 
 in
```

But this leads to test failures because of this: 

https://github.com/NixOS/nixpkgs/blob/380c95f350aa155906735c5b52b1108f9bf6b463/lib/tests/systems.nix#L256-L282

This test case basically prohibits any memoization and forces a fresh recomputation on each call.

# Measurements

On nixpkgs 223bee05d9b8ca3df59e017ec86e6d3ea2e5fe4d.
Using nix from master branch: https://github.com/NixOS/nix/commit/5879ab15771ee04fa963603373767d312fcde6cb.

```
# before
taskset -c 2,3 hyperfine "nix-instantiate ../nixpkgs -A hello --readonly-mode" --warmup 8
Benchmark 1: nix-instantiate ../nixpkgs -A hello --readonly-mode
  Time (mean ± σ):     190.5 ms ±   3.0 ms    [User: 126.0 ms, System: 64.0 ms]
  Range (min … max):   186.5 ms … 195.2 ms    15 runs
NIX_SHOW_STATS=1 nix-instantiate ../nixpkgs -A hello --readonly-mode |& tail -n +3 | jq ".gc.totalBytes"
62869712
# with the suggested patch
taskset -c 2,3 hyperfine "nix-instantiate ../nixpkgs -A hello --readonly-mode" --warmup 8
Benchmark 1: nix-instantiate ../nixpkgs -A hello --readonly-mode
  Time (mean ± σ):     182.5 ms ±   2.5 ms    [User: 118.4 ms, System: 63.6 ms]
  Range (min … max):   177.0 ms … 186.9 ms    16 runs
NIX_SHOW_STATS=1 nix-instantiate ../nixpkgs -A hello --readonly-mode |& tail -n +3 | jq ".gc.totalBytes"
60096752
```

# Question

Is the extra overhead really worth it? Is there a way to make this function less expensive?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421579
