From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: 2.42.11 -> 2.42.12
Date: Thu, 16 May 2024 16:28:00 +0000
Message-ID: <312036.c2115685144@nixpkgs.nixlore.dev>
In-Reply-To: <312036@nixpkgs.nixlore.dev>
References: <312036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312036#issuecomment-2115685144
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needs partial revert of #308976

Great catch! I used merge-base of `master`/`staging`. Nicked `staging-next`/`staging` instead and got the conflict. Dropped the patch as:

```diff
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -21,7 +21,6 @@
 , buildPackages
 , withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
 , gobject-introspection
-, fetchpatch
 }:

 stdenv.mkDerivation (finalAttrs: {
@@ -42,12 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Move installed tests to a separate output
     ./installed-tests-path.patch
-    # Remove post 2.42.11
-    (fetchpatch {
-      name = "fix-meson.build-typo.patch";
-      url = "https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/commit/238893d8cd6f9c2616a05ab521a29651a17a38c2.patch";
-      hash = "sha256-6IhdNH6hhygSXD7EJo/hoBLFeb2lJlBIHNBPTkA3Do0=";
-    })
   ];

   # gdk-pixbuf-thumbnailer is not wrapped therefore strictDeps will work
```
