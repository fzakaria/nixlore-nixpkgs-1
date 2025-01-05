From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sun, 05 Jan 2025 03:05:34 +0000
Message-ID: <370949.c2571482740@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#issuecomment-2571482740
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s the simplest possible diff that gets things building as before with no patches (though I’d prefer an `assert` on the version attached to these to ensure they get removed on the next bump, or at least a comment):

```diff
diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 95d63d7724..adb4d7bba1 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -1,6 +1,5 @@
-args@{
+{
   stdenv,
-  gcc13Stdenv,
   lib,
   fetchFromGitHub,
   pkg-config,
@@ -99,7 +98,6 @@
       commaSepList = lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) attrset));
     in
     lib.withFeatureAs (commaSepList != "") featureName commaSepList;
-  stdenv = if args.stdenv.cc.isGNU then args.gcc13Stdenv else args.stdenv;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlterm";
@@ -185,9 +183,11 @@
       --replace "-m 4755 -o root" " "
   '';
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion -Wno-error=incompatible-function-pointer-types";
-  };
+  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
+    "-Wno-error=int-conversion"
+    "-Wno-error=incompatible-pointer-types"
+    "-Wno-error=implicit-function-declaration"
+  ];
 
   configureFlags =
     [
diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index 94fac0cb44..317131b052 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -1,7 +1,6 @@
-args@{
+{
   lib,
   stdenv,
-  gcc13Stdenv,
   fetchFromGitHub,
   shared-mime-info,
   autoconf,
@@ -53,10 +52,6 @@
 assert withFFI -> libffi != null;
 assert withMisc -> libeb != null;
 
-let
-  stdenv = if args.stdenv.cc.isGNU then args.gcc13Stdenv else args.stdenv;
-in
-
 stdenv.mkDerivation rec {
   version = "1.8.9";
   pname = "uim";
@@ -172,6 +167,8 @@
 
   dontUseCmakeConfigure = true;
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   meta = with lib; {
     homepage = src.meta.homepage;
     description = "Multilingual input method framework";
```

Here’s what’s required to get UIM up to date with the GCC 14 `configure.ac` patches instead of hacking around with warning flags – the only problem is that the `configure` script was being regenerated before patches, rather than after, which is an existing problem with the package that would break any change to the build system; I also made the existing build system patch work on the source files rather than patch generated files, as the current solution was not very robust, but I could have been lazier and simply applied the existing patch to the generated files in `postPatch` instead (incidentally, it was last adjusted when bumping UIM to a Git HEAD…):

```diff
diff --git a/pkgs/tools/inputmethods/uim/data-hook.patch b/pkgs/tools/inputmethods/uim/data-hook.patch
index be80962527..9ae83b4f29 100644
--- a/pkgs/tools/inputmethods/uim/data-hook.patch
+++ b/pkgs/tools/inputmethods/uim/data-hook.patch
@@ -1,38 +1,40 @@
---- a/gtk2/immodule/Makefile.in	2015-11-24 16:21:08.967087208 +0900
-+++ b/gtk2/immodule/Makefile.in	2015-11-24 16:22:53.316095150 +0900
-@@ -928,7 +928,6 @@
- 
- install-data-am: install-moduleLTLIBRARIES
- 	@$(NORMAL_INSTALL)
--	$(MAKE) $(AM_MAKEFLAGS) install-data-hook
- install-dvi: install-dvi-am
- 
- install-dvi-am:
-@@ -993,7 +992,7 @@
- 	distclean-compile distclean-generic distclean-libtool \
- 	distclean-tags distdir dvi dvi-am html html-am info info-am \
- 	install install-am install-data install-data-am \
--	install-data-hook install-dvi install-dvi-am install-exec \
-+	install-dvi install-dvi-am install-exec \
- 	install-exec-am install-html install-html-am install-info \
- 	install-info-am install-man install-moduleLTLIBRARIES \
- 	install-pdf install-pdf-am install-ps install-ps-am \
---- a/gtk3/immodule/Makefile.in	2015-11-24 16:21:08.971087209 +0900
-+++ b/gtk3/immodule/Makefile.in	2015-11-24 16:23:28.251097832 +0900
-@@ -896,7 +896,6 @@
- 
- install-data-am: install-moduleLTLIBRARIES
- 	@$(NORMAL_INSTALL)
--	$(MAKE) $(AM_MAKEFLAGS) install-data-hook
- install-dvi: install-dvi-am
- 
- install-dvi-am:
-@@ -959,7 +958,7 @@
- 	cscopelist-am ctags ctags-am distclean distclean-compile \
- 	distclean-generic distclean-libtool distclean-tags distdir dvi \
- 	dvi-am html html-am info info-am install install-am \
--	install-data install-data-am install-data-hook install-dvi \
-+	install-data install-data-am install-dvi \
- 	install-dvi-am install-exec install-exec-am install-html \
- 	install-html-am install-info install-info-am install-man \
- 	install-moduleLTLIBRARIES install-pdf install-pdf-am \
+diff --git a/gtk2/immodule/Makefile.am b/gtk2/immodule/Makefile.am
+index d219a5a4b0..331e127122 100644
+--- a/gtk2/immodule/Makefile.am
++++ b/gtk2/immodule/Makefile.am
+@@ -37,6 +37,7 @@
+ GTK_RC_GET_IMMODULE_FILE = $(top_builddir)/gtk2/immodule/gtk-rc-get-immodule-file
+ QUERY_COMMAND = gtk-query-immodules-2.0
+ 
++if FALSE
+ install-data-hook: gtk-rc-get-immodule-file
+ 	if test -z $(DESTDIR); then \
+ 	  if test $(libdir) = $(GTK_LIBDIR); then \
+@@ -82,6 +83,7 @@
+ 	    fi \
+ 	  fi \
+ 	fi
++endif
+ else
+ install-data-hook:
+ 
+diff --git a/gtk3/immodule/Makefile.am b/gtk3/immodule/Makefile.am
+index de58b88916..d519b03b1d 100644
+--- a/gtk3/immodule/Makefile.am
++++ b/gtk3/immodule/Makefile.am
+@@ -39,6 +39,7 @@
+ 
+ QUERY_COMMAND = gtk-query-immodules-3.0
+ 
++if FALSE
+ install-data-hook:
+ 	if test -z $(DESTDIR); then \
+ 	  if test $(libdir) = $(GTK3_LIBDIR); then \
+@@ -74,6 +75,7 @@
+ 	    fi \
+ 	  fi \
+ 	fi
++endif
+ else
+ install-data-hook:
+ 
diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index 317131b052..e89f059d11 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   shared-mime-info,
   autoconf,
   automake,
@@ -103,7 +104,7 @@
     ++ lib.optional withFFI libffi
     ++ lib.optional withMisc libeb;
 
-  prePatch = ''
+  postPatch = ''
     patchShebangs *.sh */*.sh */*/*.sh
 
     # configure sigscheme in maintainer mode or else some function tables won't get autogenerated
@@ -118,6 +119,18 @@
   '';
 
   patches = [
+    (fetchpatch {
+      name = "configure-c99-1.patch";
+      url = "https://github.com/uim/uim/commit/99fd890fa601b81ff99e5e0f1977fe309f56b90e.patch";
+      hash = "sha256-j87/Kor5mDqULnL7uors6oOAyf0+Zw0/z/TbRWP+5i4=";
+    })
+
+    (fetchpatch {
+      name = "configure-c99-2.patch";
+      url = "https://github.com/uim/uim/commit/378853ab52c6857a2794d63fd1d2deb57afb20c0.patch";
+      hash = "sha256-AKu/CoW+YryJ/GZIAa+yWqSpAxkPbRmxtWyebLvByEQ=";
+    })
+
     ./data-hook.patch
   ];
 
@@ -167,8 +180,6 @@
 
   dontUseCmakeConfigure = true;
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-
   meta = with lib; {
     homepage = src.meta.homepage;
     description = "Multilingual input method framework";
```

And finally, thanks to the effort already put in by Debian maintainers, we don’t need to do any manual work to backport the upstream `mlterm` fixes to the latest stable release, although given its age and the fact that it has accumulated 134 commits of mostly bug fixes I don’t think it would be too unreasonable to bump to HEAD or (admittedly, preferably) ask upstream for a new release:

```diff
diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index adb4d7bba1..82a40691c7 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   autoconf,
   makeDesktopItem,
@@ -110,6 +111,25 @@
     sha256 = "sha256-gfs5cdwUUwSBWwJJSaxrQGWJvLkI27RMlk5QvDALEDg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "mlterm-configure-implicit-function-declaration.patch";
+      url = "https://github.com/arakiken/mlterm/commit/1a9ee97e4574c5892bf12090b812b0538dcdf8f2.patch";
+      hash = "sha256-Kk+x5LAq+beZWE8yj5WfdS82ConLSgxNquzQd5mvOA4=";
+    })
+
+    (fetchpatch {
+      name = "mlterm-wayland-implicit-function-declaration.patch";
+      url = "https://github.com/arakiken/mlterm/commit/20ab931d5055dc5835154a75ca672fade478549f.patch";
+      hash = "sha256-rDmQ0e3dQD7UAGTX4ljOrDqTTddBqvnnRFnqDjRLAss=";
+    })
+
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/mlterm/-/raw/d9b1555e9220985e0c89a6ff5a0d58f7b18cc123/debian/patches/fix-incompat-pointer-types.patch";
+      hash = "sha256-EcI15FjQfcN8pcE1MqsBfaHQ4j+gyoeesN/WoHb7WnU=";
+    })
+  ];
+
   nativeBuildInputs =
     [
       pkg-config
@@ -183,12 +203,6 @@
       --replace "-m 4755 -o root" " "
   '';
 
-  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-    "-Wno-error=int-conversion"
-    "-Wno-error=incompatible-pointer-types"
-    "-Wno-error=implicit-function-declaration"
-  ];
-
   configureFlags =
     [
       (withFeaturesList "type-engines" enableTypeEngines)
```

Anyway.

If we just wanted a higher GCC version and for all packages to build with the minimum effort, we could have turned off the new default warnings. We did not, because those warnings point to actual problems in the code and because part of the task of a distribution is to ensure its packages are in a healthy state and move the ecosystem ahead. In fact, we tried to explicitly enable the GCC 14 warnings even on GCC 13 when we were having issues with the GCC 14 upgrade a while ago, to ensure that we could prepare for the final bump.

If we pin an old GCC every time we run into basic compilation failures, then either we effectively do not bump the compiler, or it simply defers the problems to a later date (and another person – frequently me). GCC 14 came out eight months ago, and Florian Weimer has been sending fixes for its then‐upcoming changes upstream for *years* now, as in the case of the UIM patch I linked to from over two years ago. The last UIM release was almost 2½ years ago; the last `mlterm` release was over 1½ years ago. Over *four years* passed between the previous stable UIM release and the current one. In fact, given UIM’s release cadence, GCC 13 could conceivably go out of upstream support before they cut another one. Any temporary hack until the next stable release is probably going to be there for multiple Nixpkgs releases. And pinning to an old GCC rather than doing proper fixes has other downsides too – many of the new warning flags in GCC are also things that are issues with newer versions of LLVM, so pinning the GCC version will often leave packages broken on non‐GCC platforms.

I shepherded extensive testing and fixes of GCC 14 and LLVM 19 in `staging`, and we had multiple people building entire system configurations on them before the cycle even started. As with all `staging` changes, we eventually have to distribute the effort. If the reaction to every issue is just to pin an old compiler and I and perhaps a couple of others are responsible for cleaning up after that, then I will burn out on Nixpkgs again like I have multiple times in the past. Thankfully, that hasn’t been the case so far; I’ve reviewed and merged many PRs to fix things with GCC 14 and LLVM 19. Often they simply disable warning flags (which I have, through code review nudges, frequently helped improve – sometimes including bumping to a new stable upstream version or applying patches from other distributions that fix security issues), but some of them have even included newly‐written patches sent upstream (which, to be clear, I consider supererogatory rather than an expectation, but it’s always a great outcome).

This is the first PR I’ve reviewed for this cycle that pinned an old compiler without any effort to even try disabling warning flags or applying upstream patches, and the first one where my review suggesting a better approach with pointers was dismissed from the PR with “WONTFIX” right after explicitly offering to put in time to help with any issues. I’m not saying that I expect people to go to a great amount of effort debugging everything themselves and fixing up old patches if a quick check for upstream patches and warning flags to toggle off doesn’t work – I’m happy to share my expertise from handling a lot of these issues and put effort in to quickly fix packages, and I’ll readily agree that sometimes turning off the warning flags and waiting for upstream is the only reasonable fix – but I can only help out if maintainers want to cooperate.

I hope you will find one of my diffs acceptable, but more than that I hope you’ll think about how this kind of code review dynamic affects the people who put in the most cumulative effort to working to ensure Nixpkgs keeps up with core toolchain changes. Working on `staging` is a hard life – we have to spend many hours doing builds to test changes, most of the Nixpkgs tooling doesn’t consider its challenges and sometimes actively impedes work, and in the end the main feedback we get is complaints from users asking why any change was ever approved that ended up breaking their favourite leaf package. It’s not made easier when package maintainers are dismissive in response to attempts to nudge towards more sustainable solutions that keep work distributed amongst package maintainers and leave the tree in a healthier state. (In fact, I had to promise Alyssa, one of our most prolific compiler maintainers, to ensure that people don’t just blindly switch off the new warnings without looking for updates or patches – something I had already been planning on, because I have seen what it is like when properly handling the [fallout of mass migrations](https://github.com/NixOS/nixpkgs/issues/332957) doesn’t get adequately distributed amongst package maintainers.)
