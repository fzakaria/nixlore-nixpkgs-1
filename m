From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] mkPackageWithDeps: Allow non-pkgs deps
Date: Sun, 17 Mar 2024 21:58:24 +0000
Message-ID: <296769.patch.01678321ee7d@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/01678321ee7d924c911d295a65114b290a8026bd
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demo:

```diff
diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 0cf0ae493b72..69921e14ffc6 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -1,9 +1,13 @@
-{ mkPackageWithDeps, layers }: mkPackageWithDeps ({ stdenv, fetchurl, testers, lib, callPackage, nixos }: [
+{ mkPackageWithDeps, layers }: mkPackageWithDeps ({ stdenv, fetchurl, testers, lib, callPackage, nixos, haskellPackages, omnidoc }: [
   (layers.derivation { inherit stdenv; })
   (this: old: {
     name = "hello";
     version = "2.12.1";

+    deps = old.deps // {
+      omnidoc = haskellPackages.pandoc;
+    };
+
     setup = old.setup or {} // {
       src = fetchurl {
         url = "mirror://gnu/hello/hello-${this.version}.tar.gz";
@@ -24,6 +28,10 @@
       run = callPackage ./test.nix { hello = this.public; };
     };

+    public = old.public // {  # passthru, just to show that it works
+      inherit omnidoc;
+    };
+
     meta = with lib; {
       description = "A program that produces a familiar, friendly greeting";
       longDescription = ''
```
---
 pkgs/build-support/package/make-package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 1122d89779c6..fba77cca659b 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -152,13 +152,21 @@ let
   layers.withDeps =
     f: this: old:
     let
-      spy = lib.setFunctionArgs (args: { inherit args; }) (lib.functionArgs f);
+      fargs = lib.functionArgs f;
+      spy = lib.setFunctionArgs (args: { inherit args; }) (
+        lib.mapAttrs (
+          _k: _v:
+          # say we have a default, so that unknown attrs aren't a problem and
+          # they can be defined by a subsequent layer.
+          true
+        ) fargs
+      );
       # TODO: make callPackage a parameter?
       values = (callPackage spy { }).args;
       old2 = old // {
         deps = old.deps or { } // values;
       };
-      r = f (lib.mapAttrs (name: value: this.deps.${name}) values);
+      r = f (lib.mapAttrs (name: value: this.deps.${name}) fargs);
       r' = if lib.isList r then lib.composeManyExtensions r else r;
     in
     old2 // r' this old2;
