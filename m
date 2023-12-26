From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Tue, 26 Dec 2023 00:46:43 +0000
Message-ID: <276408.rc1436175192@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436159734@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436159734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436175192
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -143,6 +153,8 @@ stdenv.mkDerivation rec {
>      libjack2
>    ];
>  
> +  propagatedBuildInputs = libsoup_3.propagatedUserEnvPackages;

[edit] -- trying to load glib-networking from libsoup seems error prone. glib lazily loads the gio models once, thus libsoup init must take place before the lazy initialization in glib happens. thus i do not think patching soup_init is a robust solution given libsoup is dlopened and loaded at runtime.

with the cycle removed, this patch to [libsoup/soup-init.c](https://gitlab.gnome.org/GNOME/libsoup/-/blob/2a592b114092b0105f9f27af17225a3b35c288f8/libsoup/soup-init.c) loads glib-networking on init.
```diff
diff --git a/libsoup/soup-init.c b/libsoup/soup-init.c
index 8a33c77..11f9867 100644
--- a/libsoup/soup-init.c
+++ b/libsoup/soup-init.c
@@ -11,6 +11,7 @@
 
 #include <glib/gi18n-lib.h>
 #include <gmodule.h>
+#include <gio/gio.h>
 #include "gconstructor.h"
 
 #ifdef G_OS_WIN32
@@ -53,6 +54,8 @@ soup_init (void)
 
         if (soup2_is_loaded ())
                 g_error ("libsoup2 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.");
+
+        g_io_modules_scan_all_in_directory ("@nixGlibNetworking@");
 }
 
 #if defined (G_OS_WIN32)

```
however, this will double load the module if it is also present in GIO_EXTRA_MODULES. things still work in that case but there are some warnings printed. another option is to add the path to the environment at init.
