From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock,swaybg: fix svg support
Date: Mon, 31 Mar 2025 12:14:31 +0000
Message-ID: <378270.c2766043550@nixpkgs.nixlore.dev>
In-Reply-To: <378270@nixpkgs.nixlore.dev>
References: <378270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378270#issuecomment-2766043550
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdk-pixbuf only supports one GDK_PIXBUF_MODULE_FILE and support for multiple files will (most likely) not be implemented by upstream (see https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/issues/247).

It would be possible to implement a patch like this into nixpkgs:
```diff
@@ -12,9 +12,11 @@
   gdk-pixbuf,
   wayland-scanner,
   wrapGAppsNoGuiHook,
-  librsvg
-}:
+  gnome,
+  librsvg,
 
+  gdkPixbufExtraLoaders ? [ librsvg ]
+}:
 stdenv.mkDerivation rec {
   pname = "swaybg";
   version = "1.2.1";
@@ -42,9 +44,12 @@ stdenv.mkDerivation rec {
     wayland-protocols
     cairo
     gdk-pixbuf
-    librsvg
   ];
 
+  env.GDK_PIXBUF_MODULE_FILE = gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+    extraLoaders = gdkPixbufExtraLoaders;
+  };
+
   mesonFlags = [
     "-Dgdk-pixbuf=enabled"
     "-Dman-pages=enabled"
```

Then you could override gdkPixbufExtraLoaders in your config.
If you want, I can make a PR to add this to `swaybg` and `swaylock`.

EDIT: Fixed the patch
