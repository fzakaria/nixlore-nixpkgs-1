From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.path.splitStorePath: init
Date: Wed, 13 Dec 2023 03:57:16 +0000
Message-ID: <273884.patch.99a25e3a72d9@nixpkgs.nixlore.dev>
In-Reply-To: <273884@nixpkgs.nixlore.dev>
References: <273884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273884/commits/99a25e3a72d966d69adbf43ec2d42ed08df6d9c5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix    | 70 +++++++++++++++++++++++++++++++++++++++++
 lib/path/tests/unit.nix | 44 +++++++++++++++++++++++++-
 2 files changed, 113 insertions(+), 1 deletion(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index e6b385c0aee0..8b3896442a99 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -127,6 +127,9 @@ let
   storeDirComponents = splitRelPath ("./" + storeDir);
   # The number of store directory components, typically 2
   storeDirLength = length storeDirComponents;
+  # The number of store path components, typically 3,
+  # e.g. the length of [ "nix" "store" "nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-example" ]
+  storePathLength = storeDirLength + 1;
 
   # Type: [ String ] -> Bool
   #
@@ -402,6 +405,73 @@ in /* No rec! Add dependencies on this file at the top. */ {
       "lib.path.hasStorePathPrefix: Argument has a filesystem root (${toString deconstructed.root}) that's not /, which is currently not supported.";
     componentsHaveStorePathPrefix deconstructed.components;
 
+  /*
+    Split the [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path)
+    from a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path).
+    If the path does not [have a store path as a prefix](#function-library-lib.path.hasStorePathPrefix), an error is thrown.
+
+    The result is an attribute set with these attributes:
+    - `storePath`: The store path, typically of the form `/nix/store/<hash>-<name>`.
+    - `subpath`: The [normalised subpath string](#function-library-lib.path.subpath.normalise) that when [appended](#function-library-lib.path.append) to `storePath` returns the original path.
+
+    :::{.note}
+    As with all functions of this `lib.path` library, it does not work on paths in strings,
+    which is how you'd typically get store paths.
+
+    Instead, this function only handles path values themselves,
+    which occur when Nix files in the store use relative path expressions.
+    :::
+
+    Type:
+      splitStorePath :: Path -> { storePath :: Path, subpath :: String }
+
+    Example:
+      splitStorePath /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo/bar/baz
+      => {
+        storePath = /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo;
+        subpath = "./bar/baz";
+      }
+
+      # The store directory is not a store path
+      splitStorePath /nix/store
+      => <error>
+
+      splitStorePath /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo
+      => {
+        storePath = /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo;
+        subpath = "./.";
+      }
+
+      # Paths without a store path prefix give an error.
+      splitStorePath /foo/bar
+      => <error>
+  */
+  splitStorePath =
+    # The path to split the store path off of
+    path:
+    let
+      deconstructed = deconstructPath path;
+
+      storePathComponents = take storePathLength deconstructed.components;
+      subpathComponents = drop storePathLength deconstructed.components;
+    in
+    assert assertMsg
+      (isPath path)
+      "lib.path.splitStorePath: Argument is of type ${typeOf path}, but a path was expected";
+    assert assertMsg
+      # This function likely breaks or needs adjustment if used with other filesystem roots, if they ever get implemented.
+      # Let's try to error nicely in such a case, though it's unclear how an implementation would work even and whether this could be detected.
+      # See also https://github.com/NixOS/nix/pull/6530#discussion_r1422843117
+      (deconstructed.root == /. && toString deconstructed.root == "/")
+      "lib.path.splitStorePath: Argument (${toString path}) has a filesystem root (${toString deconstructed.root}) that's not /, which is currently not supported.";
+    assert assertMsg
+      (componentsHaveStorePathPrefix deconstructed.components)
+      "lib.path.splitStorePath: Argument (${toString path}) does not have a store path as a prefix.";
+    {
+      storePath = deconstructed.root + ("/" + joinRelPath storePathComponents);
+      subpath = joinRelPath subpathComponents;
+    };
+
   /*
     Whether a value is a valid subpath string.
 
diff --git a/lib/path/tests/unit.nix b/lib/path/tests/unit.nix
index 9b0a0b2714aa..5ec55f1aab23 100644
--- a/lib/path/tests/unit.nix
+++ b/lib/path/tests/unit.nix
@@ -3,7 +3,15 @@
 { libpath }:
 let
   lib = import libpath;
-  inherit (lib.path) hasPrefix removePrefix append splitRoot hasStorePathPrefix subpath;
+  inherit (lib.path)
+    hasPrefix
+    removePrefix
+    append
+    splitRoot
+    hasStorePathPrefix
+    splitStorePath
+    subpath
+    ;
 
   # This is not allowed generally, but we're in the tests here, so we'll allow ourselves.
   storeDirPath = /. + builtins.storeDir;
@@ -119,6 +127,40 @@ let
       expected = true;
     };
 
+    testSplitStorePathExample1 = {
+      expr = (builtins.tryEval (splitStorePath /home/user)).success;
+      expected = false;
+    };
+    testSplitStorePathExample2 = {
+      expr = (builtins.tryEval (splitStorePath storeDirPath)).success;
+      expected = false;
+    };
+    testSplitStorePathExample3 = {
+      expr = (builtins.tryEval (splitStorePath (storeDirPath + "/.links/10gg8k3rmbw8p7gszarbk7qyd9jwxhcfq9i6s5i0qikx8alkk4hq"))).success;
+      expected = false;
+    };
+    testSplitStorePathExample4 = {
+      expr = splitStorePath (storeDirPath + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo");
+      expected = {
+        storePath = storeDirPath + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo";
+        subpath = "./.";
+      };
+    };
+    testSplitStorePathExample5 = {
+      expr = splitStorePath (storeDirPath + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo/bar/baz");
+      expected = {
+        storePath = storeDirPath + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo";
+        subpath = "./bar/baz";
+      };
+    };
+    testSplitStorePathExample6 = {
+      expr = splitStorePath (storeDirPath + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo.drv");
+      expected = {
+        storePath = storeDirPath + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo.drv";
+        subpath = "./.";
+      };
+    };
+
     # Test examples from the lib.path.subpath.isValid documentation
     testSubpathIsValidExample1 = {
       expr = subpath.isValid null;
