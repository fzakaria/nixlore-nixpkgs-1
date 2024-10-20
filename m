From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] substituteAll: validate arguments
Date: Sun, 20 Oct 2024 15:34:02 +0000
Message-ID: <350039.patch.05624e48e28d@nixpkgs.nixlore.dev>
In-Reply-To: <350039@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039/commits/05624e48e28d1243aed7b0282f0cfdd9d988a8fd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So no one can repeat my mistakes.
---
 .../substitute/substitute-all.nix             | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index f49d56041f7e..c6fc688d50e6 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -1,12 +1,22 @@
-{ stdenvNoCC }:
-
-args:
-
+{ lib, stdenvNoCC }:
 # see the substituteAll in the nixpkgs documentation for usage and constraints
-stdenvNoCC.mkDerivation ({
-  name = if args ? name then args.name else baseNameOf (toString args.src);
-  builder = ./substitute-all.sh;
-  inherit (args) src;
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-} // args)
+args:
+let
+  # keep this in sync with substituteAll
+  isInvalidArgName = x: builtins.match "^[a-z][a-zA-Z0-9_]*$" x == null;
+  invalidArgs = builtins.filter isInvalidArgName (builtins.attrNames args);
+in
+  if invalidArgs == [] then
+    stdenvNoCC.mkDerivation ({
+      name = if args ? name then args.name else baseNameOf (toString args.src);
+      builder = ./substitute-all.sh;
+      inherit (args) src;
+      preferLocalBuild = true;
+      allowSubstitutes = false;
+    } // args)
+  else throw ''
+    Argument names for `pkgs.substituteAll` must:
+      - start with a lower case ASCII letter
+      - only contain ASCII letters, digits and underscores
+    Found invalid argument names: ${lib.concatStringsSep ", " invalidArgs}.
+  ''
