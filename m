From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/trivial: add isFlake information
Date: Wed, 03 Jan 2024 17:08:13 +0000
Message-ID: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
In-Reply-To: <278522@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522/commits/ab358509ce4d87f4399c5693fcdcc394d352a695
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to be used for making NixOS pick up that it is being
used from a flake and configure the NIX_PATH and flake registry
appropriately.
---
 lib/flake-info.nix |  3 +++
 lib/trivial.nix    | 12 ++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/lib/flake-info.nix b/lib/flake-info.nix
index dd57462899aa..b03773f5e9cf 100644
--- a/lib/flake-info.nix
+++ b/lib/flake-info.nix
@@ -17,6 +17,9 @@ finalLib: prevLib: # lib overlay
       ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
     revisionWithDefault = default: self.rev or default;
 
+    # this overrides lib/trivial.nix, in which isFlake is unconditionally set
+    # to false.
+    isFlake = true;
     # This overrides the nixpkgsStorePathString logic in lib/trivial.nix for
     # the special case of flakes, where we are in pure eval mode and thus
     # would not be able to use builtins.storePath to establish a dependency on
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 90178deee847..33b262cdaa20 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -274,6 +274,18 @@ in {
       # Here ../. is not in the store already, so we need to use string interpolation to copy the path to the store.
       "${../.}";
 
+  /* Whether this nixpkgs is being used directly as a flake.
+
+     Note that this is not set for `import nixpkgs` from another flake; it is
+     only set if using `nixpkgs.lib` or the `lib` flake.
+
+     Type: Bool
+   */
+  isFlake =
+    # Note: this is overlayed by lib/flake-info.nix if nixpkgs is used directly
+    # as a flake.
+    false;
+
   /* Determine whether the function is being called from inside a Nix
      shell.
 
