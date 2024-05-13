From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Mon, 13 May 2024 23:50:56 +0000
Message-ID: <293417.c2109014310@nixpkgs.nixlore.dev>
In-Reply-To: <293417@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#issuecomment-2109014310
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I came up with a fix for `inochi` stuff

This should go in the `postConfigure` of `pkgs/applications/misc/inochi2d/generic.nix`
```
inochi2d_dir=("$DUB_HOME"/packages/inochi2d/*/inochi2d)
patch -p1 -d "$inochi2d_dir" < ${./ldc-1.38.0-compat.patch}
```
Where `ldc-1.38.0-compat.patch` is the following:
```diff
diff --git a/source/inochi2d/core/nodes/drivers/package.d b/source/inochi2d/core/nodes/drivers/package.d
index 9a46846..01046b6 100644
--- a/source/inochi2d/core/nodes/drivers/package.d
+++ b/source/inochi2d/core/nodes/drivers/package.d
@@ -17,10 +17,8 @@ public import inochi2d.core.nodes.drivers.simplephysics;
 */
 @TypeId("Driver")
 abstract class Driver : Node {
-private:
-    this() { }
-
 protected:
+    this() { }
     /**
         Constructs a new Driver node
     */
diff --git a/source/inochi2d/core/nodes/package.d b/source/inochi2d/core/nodes/package.d
index 6090355..5045361 100644
--- a/source/inochi2d/core/nodes/package.d
+++ b/source/inochi2d/core/nodes/package.d
@@ -74,8 +74,6 @@ void inClearUUIDs() {
 @TypeId("Node")
 class Node : ISerializable {
 private:
-    this() { }
-
     @Ignore
     Puppet puppet_;
 
@@ -98,6 +96,8 @@ private:
     string nodePath_;
 
 protected:
+    this() { }
+
     bool preProcessed  = false;
     bool postProcessed = false;
 
```
Not sure if this should be in this PR or a separate one.
