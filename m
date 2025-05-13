From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.path.append: Accept string for first argument
Date: Tue, 13 May 2025 22:57:24 +0000
Message-ID: <406887.patch.864e6221b995@nixpkgs.nixlore.dev>
In-Reply-To: <406887@nixpkgs.nixlore.dev>
References: <406887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406887/commits/864e6221b995917f254032f025aa66f486cc8f1f
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.path.append` is equivalent to `+` except it produces error messages
if you feed it non-paths. This is frustrating for users, because many
APIs in Nix do not represent paths as path-type values.

Notably:
- `outPath` on derivations and Flake inputs is a string, not a path.
- `builtins.path`, bizarrely, returns a string instead of a path (not
  that the documentation makes this clear).

Using path-type values often leads to duplicate copies of Nix store
paths; the only workaround is to use `builtins.toString` to produce
paths.

See: https://github.com/NixOS/nix/issues/9428
---
 lib/path/default.nix    | 12 ++++++++----
 lib/path/tests/unit.nix |  6 +++++-
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 1284bed94bb0..bbfcadc3fcad 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -175,7 +175,7 @@ in
     Append a subpath string to a path.
 
     Like `path + ("/" + string)` but safer, because it errors instead of returning potentially surprising results.
-    More specifically, it checks that the first argument is a [path value type](https://nixos.org/manual/nix/stable/language/values.html#type-path"),
+    More specifically, it checks that the first argument is a [path value type](https://nixos.org/manual/nix/stable/language/values.html#type-path") or a string,
     and that the second argument is a [valid subpath string](#function-library-lib.path.subpath.isValid).
 
     Laws:
@@ -217,7 +217,7 @@ in
     => /foo/bar
 
     # first argument needs to be a path value type
-    append "/foo" "bar"
+    append 0 "bar"
     => <error>
 
     # second argument needs to be a valid subpath string
@@ -238,8 +238,12 @@ in
     path:
     # The subpath string to append
     subpath:
-    assert assertMsg (isPath path)
-      ''lib.path.append: The first argument is of type ${builtins.typeOf path}, but a path was expected'';
+    # Note: strings are paths in Nix:
+    # - `outPath` on derivations and Flake inputs is a string, not a path.
+    # - `builtins.path`, bizarrely, returns a string instead of a path (not
+    #   that the documentation makes this clear).
+    assert assertMsg (isPath path || isString path)
+      ''lib.path.append: The first argument is of type ${builtins.typeOf path}, but a path or string was expected'';
     assert assertMsg (isValid subpath) ''
       lib.path.append: Second argument is not a valid subpath string:
           ${subpathInvalidReason subpath}'';
diff --git a/lib/path/tests/unit.nix b/lib/path/tests/unit.nix
index fa2e004e9c3a..63689ac4a4cd 100644
--- a/lib/path/tests/unit.nix
+++ b/lib/path/tests/unit.nix
@@ -30,7 +30,7 @@ let
       expected = /foo/bar;
     };
     testAppendExample4 = {
-      expr = (builtins.tryEval (append "/foo" "bar")).success;
+      expr = (builtins.tryEval (append { } "bar")).success;
       expected = false;
     };
     testAppendExample5 = {
@@ -324,6 +324,10 @@ let
       expr = (builtins.tryEval (subpath.components "/foo")).success;
       expected = false;
     };
+    testAppendString = {
+      expr = append "/puppy" "doggy";
+      expected = "/puppy/doggy";
+    };
   };
 in
 if cases == [ ] then
