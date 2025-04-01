From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] substituteAll: deprecate
Date: Tue, 01 Apr 2025 20:24:33 +0000
Message-ID: <395275.patch.fe7dba685893@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275/commits/fe7dba685893030b2dec2b002164069ec9b7366a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md          |  2 +
 .../substitute/substitute-all.nix             | 39 ++++++++++---------
 2 files changed, 23 insertions(+), 18 deletions(-)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 346319db23ab..1d9cd80d851b 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -112,6 +112,8 @@
 
 - All support for 32‐bit Darwin systems has been dropped.
 
+- `substituteAll` has been deprecated in favor of `replaceVars` and will be removed in the next release.
+
 - Default ICU version updated from 74 to 76
 
 - Apache Kafka was updated to `>= 4.0.0`. Please note that this is the first release which operates
diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index 7f8d55449472..1135c822e22d 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -6,21 +6,24 @@ let
   isInvalidArgName = x: builtins.match "^[a-z][a-zA-Z0-9_]*$" x == null;
   invalidArgs = builtins.filter isInvalidArgName (builtins.attrNames args);
 in
-if invalidArgs == [ ] then
-  stdenvNoCC.mkDerivation (
-    {
-      name = if args ? name then args.name else baseNameOf (toString args.src);
-      builder = ./substitute-all.sh;
-      inherit (args) src;
-      preferLocalBuild = true;
-      allowSubstitutes = false;
-    }
-    // args
-  )
-else
-  throw ''
-    Argument names for `pkgs.substituteAll` must:
-      - start with a lower case ASCII letter
-      - only contain ASCII letters, digits and underscores
-    Found invalid argument names: ${lib.concatStringsSep ", " invalidArgs}.
-  ''
+# TODO(@wolfgangwalther): Remove substituteAll, the nix function, after 25.05 branch-off.
+lib.warn "substituteAll is deprecated and will be removed in 25.11. Use replaceVars instead." (
+  if invalidArgs == [ ] then
+    stdenvNoCC.mkDerivation (
+      {
+        name = if args ? name then args.name else baseNameOf (toString args.src);
+        builder = ./substitute-all.sh;
+        inherit (args) src;
+        preferLocalBuild = true;
+        allowSubstitutes = false;
+      }
+      // args
+    )
+  else
+    throw ''
+      Argument names for `pkgs.substituteAll` must:
+        - start with a lower case ASCII letter
+        - only contain ASCII letters, digits and underscores
+      Found invalid argument names: ${lib.concatStringsSep ", " invalidArgs}.
+    ''
+)
