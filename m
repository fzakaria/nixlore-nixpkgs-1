From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File set library tracking issue and feature requests
Date: Fri, 08 Dec 2023 01:31:58 +0000
Message-ID: <266356.c1846417305@nixpkgs.nixlore.dev>
In-Reply-To: <266356@nixpkgs.nixlore.dev>
References: <266356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266356#issuecomment-1846417305
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `builtins.readFileType` only exists in 2.13 and up (and 2.13 only because it was backported: https://github.com/NixOS/nix/pull/8763). Before that, the only way to get the file type was to use `builtins.readDir` on the _parent_ directory (see [`lib.pathType`](https://github.com/NixOS/nixpkgs/blob/35a1da9231a0dfcd158a22710e9137c35d1338f0/lib/filesystem.nix#L35-L49)), which in case of store paths, is `/nix/store`, which is why that error gets thrown.

I did actually write a workaround for this in https://github.com/NixOS/nixpkgs/pull/222981 (see patch in details below), but it's a bit hacky, it assumes that any `/nix/store/*` path in pure evaluation is always a directory, which isn't necessarily the case, though it would be good enough for file sets, since it can only filter directories anyways.

We could consider applying this patch, probably locally for just file sets. And alternatively, throw a better error message if such a case is detected.

Nixpkgs patch
```diff
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 5569b8ac80fd..0d0019771a13 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -9,6 +9,24 @@ let
   inherit (builtins)
     readDir
     pathExists
+    storeDir
+    ;
+
+  inherit (lib.trivial)
+    inPureEvalMode
+    ;
+
+  inherit (lib.path)
+    deconstruct
+    ;
+
+  inherit (lib.path.components)
+    fromSubpath
+    ;
+
+  inherit (lib.lists)
+    take
+    length
     ;
 
   inherit (lib.filesystem)
@@ -33,20 +51,41 @@ in
       => "regular"
   */
   pathType =
-    builtins.readFileType or
+    let
+      storeDirComponents = fromSubpath "./${storeDir}";
+
+      legacy = path:
+        if ! pathExists path
+        # Fail irrecoverably to mimic the historic behavior of this function and
+        # the new builtins.readFileType
+        then abort "lib.filesystem.pathType: Path ${toString path} does not exist."
+        # The filesystem root is the only path where `dirOf / == /` and
+        # `baseNameOf /` is not valid. We can detect this and directly return
+        # "directory", since we know the filesystem root can't be anything else.
+        else if dirOf path == path
+        then "directory"
+        else (readDir (dirOf path)).${baseNameOf path};
+
+      legacyPureEval = path:
+        let
+          # This is a workaround for the fact that `lib.filesystem.pathType` doesn't work correctly on /nix/store/...-name paths in pure evaluation mode. For file set combinators it's safe to assume that
+          pathParts = deconstruct path;
+          assumeDirectory =
+            storeDirComponents == take (length pathParts.components - 1) pathParts.components;
+        in
+        if assumeDirectory then
+          "directory"
+        else
+          legacy path;
+
+    in
+    if builtins ? readFileType then
+      builtins.readFileType
     # Nix <2.14 compatibility shim
-    (path:
-      if ! pathExists path
-      # Fail irrecoverably to mimic the historic behavior of this function and
-      # the new builtins.readFileType
-      then abort "lib.filesystem.pathType: Path ${toString path} does not exist."
-      # The filesystem root is the only path where `dirOf / == /` and
-      # `baseNameOf /` is not valid. We can detect this and directly return
-      # "directory", since we know the filesystem root can't be anything else.
-      else if dirOf path == path
-      then "directory"
-      else (readDir (dirOf path)).${baseNameOf path}
-    );
+    else if inPureEvalMode then
+      legacyPureEval
+    else
+      legacy;
 
   /*
     Whether a path exists and is a directory.
```
