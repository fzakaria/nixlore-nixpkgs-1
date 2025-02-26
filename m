From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix modrinth-app for non-GTK
Date: Wed, 26 Feb 2025 01:12:48 +0000
Message-ID: <382436.r2642796798@nixpkgs.nixlore.dev>
In-Reply-To: <382436@nixpkgs.nixlore.dev>
References: <382436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382436#pullrequestreview-2642796798
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this!

It seems you're on the right track here, but Nixpkgs *should* have hooks to do what you're trying automatically. Could you see if the following diff fixes your issues instead?

```diff
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -4,7 +4,9 @@
   addDriverRunpath,
   alsa-lib,
   flite,
+  glib,
   glib-networking,
+  gsettings-desktop-schemas,
   jdk17,
   jdk21,
   jdk8,
@@ -30,9 +32,17 @@ symlinkJoin {

   paths = [ modrinth-app-unwrapped ];

-  nativeBuildInputs = [ wrapGAppsHook4 ];
+  strictDeps = true;

-  buildInputs = [ glib-networking ];
+  nativeBuildInputs = [
+    glib
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    gsettings-desktop-schemas
+  ];

   runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (
     lib.makeLibraryPath [
```
