From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.fileset.toSource: Optimise unknown file type error
Date: Thu, 26 Oct 2023 00:22:41 +0000
Message-ID: <263478.patch.47c81d3286bd@nixpkgs.nixlore.dev>
In-Reply-To: <263478@nixpkgs.nixlore.dev>
References: <263478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263478/commits/47c81d3286bd027d5b55fa581f9502eff4ea8822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared to the parent commit, this removes any detectable performance
cost :)
---
 lib/fileset/internal.nix | 55 ++++++++++++++++++++--------------------
 1 file changed, 28 insertions(+), 27 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index afaa8363373c..76b95c6ae471 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -432,37 +432,38 @@ rec {
           # but builtins.path doesn't call the filter function on the `path` argument itself,
           # meaning this function can never receive "/" as an argument
           pathSlash = path + "/";
-
-          include =
-            # Same as `hasPrefix pathSlash baseString`, but more efficient.
-            # With base /foo/bar we need to include /foo:
-            # hasPrefix "/foo/" "/foo/bar/"
-            if substring 0 (stringLength pathSlash) baseString == pathSlash then
-              true
-            # Same as `! hasPrefix baseString pathSlash`, but more efficient.
-            # With base /foo/bar we need to exclude /baz
-            # ! hasPrefix "/baz/" "/foo/bar/"
-            else if substring 0 baseLength pathSlash != baseString then
-              false
-            else
-              # Same as `removePrefix baseString path`, but more efficient.
-              # From the above code we know that hasPrefix baseString pathSlash holds, so this is safe.
-              # We don't use pathSlash here because we only needed the trailing slash for the prefix matching.
-              # With base /foo and path /foo/bar/baz this gives
-              # inTree (split "/" (removePrefix "/foo/" "/foo/bar/baz"))
-              # == inTree (split "/" "bar/baz")
-              # == inTree [ "bar" "baz" ]
-              inTree (split "/" (substring baseLength (-1) path));
         in
-        # This relies on the fact that Nix only distinguishes path types "directory", "regular", "symlink" and "unknown",
-        # so everything except "unknown" is allowed, seems reasonable to rely on that
-        if include && type == "unknown" then
-          throw ''
+        (
+          # Same as `hasPrefix pathSlash baseString`, but more efficient.
+          # With base /foo/bar we need to include /foo:
+          # hasPrefix "/foo/" "/foo/bar/"
+          if substring 0 (stringLength pathSlash) baseString == pathSlash then
+            true
+          # Same as `! hasPrefix baseString pathSlash`, but more efficient.
+          # With base /foo/bar we need to exclude /baz
+          # ! hasPrefix "/baz/" "/foo/bar/"
+          else if substring 0 baseLength pathSlash != baseString then
+            false
+          else
+            # Same as `removePrefix baseString path`, but more efficient.
+            # From the above code we know that hasPrefix baseString pathSlash holds, so this is safe.
+            # We don't use pathSlash here because we only needed the trailing slash for the prefix matching.
+            # With base /foo and path /foo/bar/baz this gives
+            # inTree (split "/" (removePrefix "/foo/" "/foo/bar/baz"))
+            # == inTree (split "/" "bar/baz")
+            # == inTree [ "bar" "baz" ]
+            inTree (split "/" (substring baseLength (-1) path))
+        )
+        # This is a way have an additional check in case the above is true without any significant performance cost
+        && (
+          # This relies on the fact that Nix only distinguishes path types "directory", "regular", "symlink" and "unknown",
+          # so everything except "unknown" is allowed, seems reasonable to rely on that
+          type != "unknown"
+          || throw ''
             lib.fileset.toSource: `fileset` contains a file that cannot be added to the store: ${path}
                 This file is neither a regular file nor a symlink, the only file types supported by the Nix store.
                 Therefore the file set cannot be added to the Nix store as is. Make sure to not include that file to avoid this error.''
-        else
-          include;
+        );
     in
     # Special case because the code below assumes that the _internalBase is always included in the result
     # which shouldn't be done when we have no files at all in the base
