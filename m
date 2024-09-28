From: =?utf-8?q?Leonard_Janis_Robert_K=C3=B6nig?= <ljrk@ljrk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: Package Valgrind suppression files in non-dev package
Date: Sat, 28 Sep 2024 20:42:33 +0000
Message-ID: <345182.patch.a789c3118d02@nixpkgs.nixlore.dev>
In-Reply-To: <345182@nixpkgs.nixlore.dev>
References: <345182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345182/commits/a789c3118d0246d26be638a8f5e8efe84ebdbf4b
X-GitHub-Login: ljrk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib: Valgrind suppression files packaged in glib.dev, conflicting the specification in shipped pkg-config files.

The Valgrind suppression files are currently shipped/installed to "$dev" instead of "$out", i.e., made available in the `dev` package.

However, they are generally expected to be part of the non-dev package, i.e., at
```
$(pkg-config --variable=datadir glib-2.0)/glib-2.0/valgrind
```
Indeed, the pkg-config file for `glib` even directly specifies the variable `glib_valgrind_suppressions` accordingly. Right now, it's instead shipped at
```
$(pkg-config --variable=devbindir glib-2.0)/glib-2.0/valgrind
```

Thus, move this sub-directory to "$out", just like the gdb sub-dir.
---
 pkgs/development/libraries/glib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index f44b6385b8f1..3b450afa5c9d 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -227,6 +227,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     moveToOutput "share/glib-2.0" "$dev"
     moveToOutput "share/glib-2.0/gdb" "$out"
+    moveToOutput "share/glib-2.0/valgrind" "$out"
     substituteInPlace "$dev/bin/gdbus-codegen" --replace "$out" "$dev"
     sed -i "$dev/bin/glib-gettextize" -e "s|^gettext_dir=.*|gettext_dir=$dev/share/glib-2.0/gettext|"
 
