From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hpack: 0.36.1 -> 0.37.0
Date: Fri, 13 Dec 2024 17:55:15 +0000
Message-ID: <364979.patch.55bd27ddf15b@nixpkgs.nixlore.dev>
In-Reply-To: <364979@nixpkgs.nixlore.dev>
References: <364979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364979/commits/55bd27ddf15b4a49244a39099bef41ead80777b5
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version of Haskell's `hpack` is 0.37.0. Increasingly `.cabal`
files begin with a comment that causes Nixpkgs' `hpack` to reject them
entirely:

```
-- This file has been generated from package.yaml by hpack version 0.37.0.
--
-- see: https://github.com/sol/hpack
```

```
$ hpack
shellwords.cabal was generated with a newer version of hpack, please upgrade and try again.
```

Unfortunately, `hpack`'s `--force` option does not override this error;
you need to remove the `.cabal` file in question manually, which can be
annoying in repositories with many `package.yaml` files.

Using the latest version of `hpack`, which is provided by Nixpkgs but
not set as the default for unclear reasons. `hpack ==0.36.1` is listed
as a constraint in
`pkgs/development/configuration-hackage2nix/stackage.yaml`, but
`pkgs/development/haskell-modules/configuration-common.nix` makes sure
to set `hpack = self.hpack_0_37_0` for Stack itself.

See: pkgs/test/haskell/upstreamStackHpackVersion/default.nix
---
 pkgs/by-name/hp/hpack/package.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 --
 2 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/hp/hpack/package.nix

diff --git a/pkgs/by-name/hp/hpack/package.nix b/pkgs/by-name/hp/hpack/package.nix
new file mode 100644
index 000000000000..89174589d151
--- /dev/null
+++ b/pkgs/by-name/hp/hpack/package.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  haskell,
+  haskellPackages,
+}:
+let
+  hpack =
+    if
+      builtins.compareVersions haskellPackages.hpack.version haskellPackages.hpack_0_37_0.version < 0
+    then
+      haskellPackages.hpack_0_37_0
+    else
+      lib.warn "`hpack` is newer than `hpack_0_37_0`. Please remove the override in Nixpkgs: ${builtins.toPath ./package.nix}" haskellPackages.hpack;
+
+in
+haskell.lib.compose.justStaticExecutables hpack
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0967333170e..f219bef496e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14142,8 +14142,6 @@ with pkgs;
 
   hovercraft = python3Packages.callPackage ../applications/misc/hovercraft { };
 
-  hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
-
   hpmyroom = libsForQt5.callPackage ../applications/networking/hpmyroom { };
 
   hue-cli = callPackage ../tools/networking/hue-cli { };
