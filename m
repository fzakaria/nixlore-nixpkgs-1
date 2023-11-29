From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: don't install loadables dir for static build
Date: Wed, 29 Nov 2023 16:48:12 +0000
Message-ID: <270975.patch.12c4c4977b5b@nixpkgs.nixlore.dev>
In-Reply-To: <270975@nixpkgs.nixlore.dev>
References: <270975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270975/commits/12c4c4977b5b59d070351e9e706dabd0db81a74c
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dynamic build ships a bunch of sample loadable builtins and installs
them to `$out/lib/bash`. When building statically with musl, the target
fails as it cannot produce any of the dynamically linked loadable
builtins.

Although the failure is not fatal, it also introduces an impurity due to
the heavy parallelization: _sometimes_ the files `loadables.h` and
`Makefile.sample` end up in `$out/lib/bash` depending on how fast the
compilation of the loadable builtins fails. Try the following to
reproduce the issue:

        nix build --rebuild --cores 48 nixpkgs#pkgsStatic.bash

This commit skips building and installing the loadable builtins
altogether if building statically.
---
 pkgs/shells/bash/5.nix                             | 11 +++++++++++
 .../bash/static-no-install-loadables-dir.patch     | 14 ++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/bash/static-no-install-loadables-dir.patch

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 3c4fb83e3e4e..4ce81d0cbcbf 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -60,6 +60,10 @@ stdenv.mkDerivation rec {
       url = "https://cgit.freebsd.org/ports/plain/shells/bash/files/patch-configure?id=3e147a1f594751a68fea00a28090d0792bee0b51";
       sha256 = "XHFMQ6eXTReNoywdETyrfQEv1rKF8+XFbQZP4YoVKFk=";
     })
+    # When building statically, don't install the loadables dir. Port of
+    # the following FreeBSD patch from BSD make to GNU make:
+    # https://cgit.freebsd.org/ports/plain/shells/bash/files/patch-Makefile.in?id=3e147a1f594751a68fea00a28090d0792bee0b51
+    ./static-no-install-loadables-dir.patch
     # Apply parallel build fix pending upstream inclusion:
     #   https://savannah.gnu.org/patch/index.php?10373
     # Had to fetch manually to workaround -p0 default.
@@ -87,8 +91,15 @@ stdenv.mkDerivation rec {
     "bash_cv_termcap_lib=libncurses"
   ] ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
     "--disable-nls"
+  ] ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "--enable-static-link"
   ];
 
+  # The configure script option for static linking is called `--enable-static-link`, not `--enable-static`.
+  # As the latter is a substring of the former, the stdenv setup assumes the configure script has a `--enable-static` option.
+  # We pass the `--enable-static-link` option as a `configureFlags` if we build statically.
+  dontDisableStatic = true;
+
   strictDeps = true;
   # Note: Bison is needed because the patches above modify parse.y.
   depsBuildBuild = [ buildPackages.stdenv.cc ];
diff --git a/pkgs/shells/bash/static-no-install-loadables-dir.patch b/pkgs/shells/bash/static-no-install-loadables-dir.patch
new file mode 100644
index 000000000000..eae9337789eb
--- /dev/null
+++ b/pkgs/shells/bash/static-no-install-loadables-dir.patch
@@ -0,0 +1,14 @@
+diff --git Makefile.in Makefile.in
+index 0b4df73a..1556d2b5 100644
+--- Makefile.in
++++ Makefile.in
+@@ -846,7 +846,9 @@ install:	.made installdirs
+ 		infodir=$(infodir) htmldir=$(htmldir) DESTDIR=$(DESTDIR) $@ )
+ 	-( cd $(DEFDIR) ; $(MAKE) $(MFLAGS) DESTDIR=$(DESTDIR) $@ )
+ 	-( cd $(PO_DIR) ; $(MAKE) $(MFLAGS) DESTDIR=$(DESTDIR) $@ )
++ifeq (,$(findstring -static,$(STATIC_LD)))
+ 	-( cd $(LOADABLES_DIR) && $(MAKE) $(MFLAGS) DESTDIR=$(DESTDIR) $@ )
++endif
+ 
+ install-strip:
+ 	$(MAKE) $(MFLAGS) INSTALL_PROGRAM='$(INSTALL_PROGRAM) -s' \
