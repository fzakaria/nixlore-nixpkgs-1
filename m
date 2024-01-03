From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: add trivial.nixpkgsStorePathString providing a string with context for self
Date: Wed, 03 Jan 2024 17:08:12 +0000
Message-ID: <278522.patch.328d457ea6aa@nixpkgs.nixlore.dev>
In-Reply-To: <278522@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522/commits/328d457ea6aa5322fb32508c56fd4eadabab0d8b
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an extremely subtle feature which is necessary to be able to
incur dependencies on this nixpkgs's source code without copying it
twice (https://github.com/NixOS/nix/issues/9428,
https://github.com/NixOS/nix/issues/5868).

pkgs.path is not sufficient, because actually using it incurs a copy,
which winds up looking like /nix/store/HASH-HASH-source in flakes.
Similarly, `toString pkgs.path` is not sufficient because that does not
have any string context, so it will not incur a dependency if it's used.
It's exceptionally subtle.

There are four cases:
- non flakes, pure mode: can't do anything about this, we must copy to
  the store.
- non flakes, not already in the store: can't do anything about this, we
  are copying to the store.
- non flakes, already in the store: storePath gives us a string with
  context for free.
- flakes: overlay makes it a stringification of self.outPath.

In all cases, this is a string with appropriate context to transfer this
nixpkgs to another system.
---
 flake.nix                  |  6 +++---
 lib/flake-info.nix         | 31 ++++++++++++++++++++++++++++
 lib/flake-version-info.nix | 20 ------------------
 lib/flake.nix              |  2 +-
 lib/trivial.nix            | 42 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 77 insertions(+), 24 deletions(-)
 create mode 100644 lib/flake-info.nix
 delete mode 100644 lib/flake-version-info.nix

diff --git a/flake.nix b/flake.nix
index 580f572ff32c..d1e2934f7b33 100644
--- a/flake.nix
+++ b/flake.nix
@@ -9,8 +9,8 @@
         nixpkgs = self;
       };
 
-      libVersionInfoOverlay = import ./lib/flake-version-info.nix self;
-      lib = (import ./lib).extend libVersionInfoOverlay;
+      libFlakeInfoOverlay = import ./lib/flake-info.nix self;
+      lib = (import ./lib).extend libFlakeInfoOverlay;
 
       forAllSystems = lib.genAttrs lib.systems.flakeExposed;
     in
@@ -72,7 +72,7 @@
       # information rich.
       legacyPackages = forAllSystems (system:
         (import ./. { inherit system; }).extend (final: prev: {
-          lib = prev.lib.extend libVersionInfoOverlay;
+          lib = prev.lib.extend libFlakeInfoOverlay;
         })
       );
 
diff --git a/lib/flake-info.nix b/lib/flake-info.nix
new file mode 100644
index 000000000000..dd57462899aa
--- /dev/null
+++ b/lib/flake-info.nix
@@ -0,0 +1,31 @@
+# This function produces a lib overlay to be used by the nixpkgs
+# & nixpkgs/lib flakes to provide meaningful values for
+# `lib.trivial.version` et al..
+#
+# Internal and subject to change, don't use this anywhere else!
+# Instead, consider using a public interface, such as this flake here
+# in this directory, `lib/`, or use the nixpkgs flake, which applies
+# this logic for you in its `lib` output attribute.
+
+self: # from the flake
+
+finalLib: prevLib: # lib overlay
+
+{
+  trivial = prevLib.trivial // {
+    versionSuffix =
+      ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
+    revisionWithDefault = default: self.rev or default;
+
+    # This overrides the nixpkgsStorePathString logic in lib/trivial.nix for
+    # the special case of flakes, where we are in pure eval mode and thus
+    # would not be able to use builtins.storePath to establish a dependency on
+    # this nixpkgs' sources (https://github.com/NixOS/nix/issues/5868).
+    #
+    # However, in this particular case, due to being used from a flake, we *do*
+    # have a string with context for our own sources in the store in the
+    # `outPath` of the `self` flake input, which we obtain by calling toString
+    # on it.
+    nixpkgsStorePathString = toString self;
+  };
+}
diff --git a/lib/flake-version-info.nix b/lib/flake-version-info.nix
deleted file mode 100644
index de15be94bee8..000000000000
--- a/lib/flake-version-info.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This function produces a lib overlay to be used by the nixpkgs
-# & nixpkgs/lib flakes to provide meaningful values for
-# `lib.trivial.version` et al..
-#
-# Internal and subject to change, don't use this anywhere else!
-# Instead, consider using a public interface, such as this flake here
-# in this directory, `lib/`, or use the nixpkgs flake, which applies
-# this logic for you in its `lib` output attribute.
-
-self: # from the flake
-
-finalLib: prevLib: # lib overlay
-
-{
-  trivial = prevLib.trivial // {
-    versionSuffix =
-      ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
-    revisionWithDefault = default: self.rev or default;
-  };
-}
diff --git a/lib/flake.nix b/lib/flake.nix
index ca09ed5f4a42..eac8e855bf6f 100644
--- a/lib/flake.nix
+++ b/lib/flake.nix
@@ -5,6 +5,6 @@
     let
       lib0 = import ./.;
     in {
-      lib = lib0.extend (import ./flake-version-info.nix self);
+      lib = lib0.extend (import ./flake-info.nix self);
     };
 }
diff --git a/lib/trivial.nix b/lib/trivial.nix
index b2796096e8bc..90178deee847 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -232,6 +232,48 @@ in {
 
   nixpkgsVersion = builtins.trace "`lib.nixpkgsVersion` is deprecated, use `lib.version` instead!" version;
 
+  /* The store path to this nixpkgs as a string with context. This can be used
+     to incur a dependency on this nixpkgs, for example, to symlink it into a
+     NixOS closure.
+
+     If this nixpkgs is used as a flake directly (via `nixpkgs.lib.trivial`
+     rather than via `import nixpkgs`), or it is already in the Nix store in
+     non-flake usage such as being fetched via `builtins.fetchTarball`,
+     evaluating this attribute is quick and does not copy anything new to the
+     store.
+
+     This is different than pkgs.path if nixpkgs is already in the Nix store,
+     since pkgs.path is a path to nixpkgs rather than a string-with-context,
+     and thus its usage typically, undesirably, results in copying this
+     nixpkgs.
+
+     See: https://github.com/NixOS/nix/issues/5868
+          https://github.com/NixOS/nix/issues/9428
+
+     Type: String
+  */
+
+  nixpkgsStorePathString =
+    # Note: this is overlayed by lib/flake-info.nix if nixpkgs is used directly
+    # as a flake.
+    if lib.strings.isStorePath (toString ../.) then
+      # While `toString ../.` is already a store path here, it doesn't contain
+      # a dependency on that store path in its string context.
+      # We can use `builtins.storePath` to establishes a dependency on an
+      # existing store path that nixpkgs was imported with.
+      if lib.trivial.inPureEvalMode then
+        # However, in pure eval mode, that builtin is not currently supported, see https://github.com/NixOS/nix/issues/5868.
+        # So we fall back to string interpolation of a path, which copies the path that's already in the store to the store once more,
+        # which is slow and gives it a doubly-hashed base name, but there's not much we can do
+        # See also https://github.com/NixOS/nix/issues/9428
+        "${../.}"
+      else
+        # Only outside pure eval we can actually use builtins.storePath, which can re-use the existing store path
+        builtins.storePath ../.
+    else
+      # Here ../. is not in the store already, so we need to use string interpolation to copy the path to the store.
+      "${../.}";
+
   /* Determine whether the function is being called from inside a Nix
      shell.
 
