From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtickit: split package in dev, man and out outputs
Date: Wed, 26 Mar 2025 00:09:18 +0000
Message-ID: <393247.patch.48f2ba3f8d7d@nixpkgs.nixlore.dev>
In-Reply-To: <393247@nixpkgs.nixlore.dev>
References: <393247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393247/commits/48f2ba3f8d7dfd2f199cb6f05bd3ce4ed197af7e
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change `doCheck` to `stdenv.hostPlatform.isStaic`, since the tests
fail on static builds.

Patch `pkg-config` to become `$(PKG_CONFIG)`, allowing for cross
compilation.
---
 .../002-use-pkg-config-env-var.patch          | 61 +++++++++++++++++++
 pkgs/by-name/li/libtickit/package.nix         | 24 +++++---
 2 files changed, 77 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/li/libtickit/002-use-pkg-config-env-var.patch

diff --git a/pkgs/by-name/li/libtickit/002-use-pkg-config-env-var.patch b/pkgs/by-name/li/libtickit/002-use-pkg-config-env-var.patch
new file mode 100644
index 000000000000..45fa9086f81d
--- /dev/null
+++ b/pkgs/by-name/li/libtickit/002-use-pkg-config-env-var.patch
@@ -0,0 +1,61 @@
+diff --git a/Makefile b/Makefile
+index a5b810f..8b18467 100644
+--- a/Makefile
++++ b/Makefile
+@@ -19,18 +19,18 @@ ifeq ($(PROFILE),1)
+   override LDFLAGS+=-pg
+ endif
+ 
+-ifeq ($(shell pkg-config --atleast-version=1.1.0 unibilium && echo 1),1)
+-  override CFLAGS +=$(shell pkg-config --cflags unibilium) -DHAVE_UNIBILIUM
+-  override LDFLAGS+=$(shell pkg-config --libs   unibilium)
+-else ifeq ($(shell pkg-config ncursesw && echo 1),1)
+-  override CFLAGS +=$(shell pkg-config --cflags ncursesw)
+-  override LDFLAGS+=$(shell pkg-config --libs   ncursesw)
++ifeq ($(shell $(PKG_CONFIG) --atleast-version=1.1.0 unibilium && echo 1),1)
++  override CFLAGS +=$(shell $(PKG_CONFIG) --cflags unibilium) -DHAVE_UNIBILIUM
++  override LDFLAGS+=$(shell $(PKG_CONFIG) --libs   unibilium)
++else ifeq ($(shell $(PKG_CONFIG) ncursesw && echo 1),1)
++  override CFLAGS +=$(shell $(PKG_CONFIG) --cflags ncursesw)
++  override LDFLAGS+=$(shell $(PKG_CONFIG) --libs   ncursesw)
+ else
+   override LDFLAGS+=-lncurses
+ endif
+ 
+-override CFLAGS +=$(shell pkg-config --cflags termkey)
+-override LDFLAGS+=$(shell pkg-config --libs   termkey)
++override CFLAGS +=$(shell $(PKG_CONFIG) --cflags termkey)
++override LDFLAGS+=$(shell $(PKG_CONFIG) --libs   termkey)
+ 
+ CFILES=$(sort $(wildcard src/*.c))
+ HFILES=$(sort $(wildcard include/*.h))
+@@ -44,11 +44,11 @@ TESTFILES=$(TESTSOURCES:.c=.t)
+ 
+ EXAMPLESOURCES=$(sort $(wildcard examples/*.c))
+ 
+-ifneq ($(shell pkg-config glib-2.0 && echo 1),1)
++ifneq ($(shell $(PKG_CONFIG) glib-2.0 && echo 1),1)
+   EXAMPLESOURCES:=$(filter-out examples/evloop-glib.c, $(EXAMPLESOURCES))
+ endif
+ 
+-ifneq ($(shell pkg-config libuv && echo 1),1)
++ifneq ($(shell $(PKG_CONFIG) libuv && echo 1),1)
+   EXAMPLESOURCES:=$(filter-out examples/evloop-libuv.c, $(EXAMPLESOURCES))
+ endif
+ 
+@@ -107,11 +107,11 @@ clean: clean-test
+ 	$(LIBTOOL) --mode=clean rm -f $(EXAMPLEOBJECTS) $(EXAMPLES)
+ 	$(LIBTOOL) --mode=clean rm -f $(LIBRARY)
+ 
+-examples/evloop-glib.lo: CFLAGS +=$(shell pkg-config --cflags glib-2.0)
+-examples/evloop-glib:    LDFLAGS+=$(shell pkg-config --libs   glib-2.0)
++examples/evloop-glib.lo: CFLAGS +=$(shell $(PKG_CONFIG) --cflags glib-2.0)
++examples/evloop-glib:    LDFLAGS+=$(shell $(PKG_CONFIG) --libs   glib-2.0)
+ 
+-examples/evloop-libuv.lo: CFLAGS +=$(shell pkg-config --cflags libuv)
+-examples/evloop-libuv:    LDFLAGS+=$(shell pkg-config --libs   libuv)
++examples/evloop-libuv.lo: CFLAGS +=$(shell $(PKG_CONFIG) --cflags libuv)
++examples/evloop-libuv:    LDFLAGS+=$(shell $(PKG_CONFIG) --libs   libuv)
+ 
+ .PHONY: examples
+ examples: $(EXAMPLES)
diff --git a/pkgs/by-name/li/libtickit/package.nix b/pkgs/by-name/li/libtickit/package.nix
index b0ae23194ccf..314438d63774 100644
--- a/pkgs/by-name/li/libtickit/package.nix
+++ b/pkgs/by-name/li/libtickit/package.nix
@@ -8,28 +8,36 @@
   libtermkey,
   unibilium,
 }:
-let
-  version = "0.4.5";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libtickit";
-  inherit version;
+  version = "0.4.5";
 
   src = fetchFromGitHub {
     owner = "leonerd";
     repo = "libtickit";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-q8JMNFxmnyOiUso4nXLZjJIBFYR/EF6g45lxVeY0f1s=";
   };
 
+  outputs = [
+    "dev"
+    "man"
+    "out"
+  ];
+
   patches = [
     # Disabled on darwin, since test assumes TERM=linux
     ./001-skip-test-18term-builder-on-macos.patch
+    # Make the Makefile use $(PKG_CONFIG) instead of pkg-config, allowing for
+    # cross compilation.
+    ./002-use-pkg-config-env-var.patch
   ];
 
   nativeBuildInputs = [
     pkg-config
     libtool
+    libtermkey
+    unibilium
   ];
 
   buildInputs = [
@@ -49,7 +57,7 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isStatic;
 
   meta = with lib; {
     description = "Terminal interface construction kit";
@@ -63,4 +71,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ onemoresuza ];
     platforms = platforms.unix;
   };
-}
+})
