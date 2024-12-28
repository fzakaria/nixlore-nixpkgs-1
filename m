From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gconf-3.2.6 and ORBit2-2.14.19 after staging-next 2024-12-04 #361878
Date: Sat, 28 Dec 2024 15:58:53 +0000
Message-ID: <367694.c2564368304@nixpkgs.nixlore.dev>
In-Reply-To: <367694@nixpkgs.nixlore.dev>
References: <367694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367694#issuecomment-2564368304
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, hydra seems the same failure: https://hydra.nixos.org/build/282732612

Failure detail:
```
$ nix develop -f. gnome2.ORBit2
$$ genericBuild
...
configure: error:
Linking is badly borked on your system. Please ensure your library path is correct
Check config.log for details - check near the end of the log above 'failed program was'

$ cat config.log
...
configure:12354: gcc -o conftest -g -O2    conftest.c -L/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib -lgobject-2.0 -lgthread-2.0 -pthread -Wl,--export-dynamic -lgmodule-2.0 -pthread -lglib-2.0  >&5
conftest.c:43:14: error: return type defaults to 'int' [-Wimplicit-int]
   43 |              main ()
      |              ^~~~
...
|  #include <stdio.h>
|              main ()
|              {
|                return 0;
|              }
```
`gcc-14` does not accept such `main()` any more. `./configure` needs to be regenerated with new enough `autoconf`. Unfortunately it requires some oprting and fails if applied as is:
```diff
--- a/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
+++ b/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
@@ -3,4 +3,6 @@
   stdenv,
   fetchurl,
+  autoreconfHook,
+  gtk-doc,
   pkg-config,
   glib,
@@ -26,4 +28,6 @@ stdenv.mkDerivation rec {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
+    autoreconfHook
+    gtk-doc
     pkg-config
     libintl```
```

```
$ nix build --no-link -f. gnome2.ORBit2 -L
...
test/everything/Makefile.am:81: error: using '$(srcdir)' in TESTS is currently broken: '$(srcdir)/test.sh'
...
ORBit2> autoreconf: error: automake failed with exit status: 1
```

Those failures were discovered more than 10 years ago: https://bugs.gentoo.org/454956.

I'll try a last-resort hack to add a bunch of `-Wno-error=` flags.

But I also suggest checking what in your system uses `gnome2` packages and trying to migrate to something supported upstream.
