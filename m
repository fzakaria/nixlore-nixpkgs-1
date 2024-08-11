From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] xen: deduplicate common patches and drop figs
Date: Sun, 11 Aug 2024 17:00:06 +0000
Message-ID: <333948.patch.e1d3b403f3b6@nixpkgs.nixlore.dev>
In-Reply-To: <333948@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948/commits/e1d3b403f3b601c3a0001a98c4da6d6f3feea1de
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IPXE patch is the same across all versions.
Let us put generic patches in the new generic/ directory.

We also disable figs, as they were broken.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../xen/4.16/0000-xen-ipxe-src-4.16.patch     | 27 -------------------
 .../4.16/0001-xen-fig-geneneration-4.16.patch | 16 -----------
 .../virtualization/xen/4.16/default.nix       |  5 +---
 .../xen/4.17/0000-xen-ipxe-src-4.17.patch     | 27 -------------------
 .../4.17/0001-xen-fig-geneneration-4.17.patch | 16 -----------
 .../virtualization/xen/4.17/default.nix       |  5 +---
 .../xen/4.18/0000-xen-ipxe-src-4.18.patch     | 27 -------------------
 .../4.18/0001-xen-fig-geneneration-4.18.patch | 16 -----------
 .../virtualization/xen/4.18/default.nix       |  5 +---
 .../xen/4.19/0000-xen-ipxe-src-4.19.patch     | 27 -------------------
 .../4.19/0001-xen-fig-geneneration-4.19.patch | 16 -----------
 .../virtualization/xen/4.19/default.nix       |  5 +---
 .../generic/0000-xen-ipxe-src-generic.patch   | 27 +++++++++++++++++++
 .../virtualization/xen/generic/default.nix    | 11 ++++----
 14 files changed, 36 insertions(+), 194 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/xen/4.16/0000-xen-ipxe-src-4.16.patch
 delete mode 100644 pkgs/applications/virtualization/xen/4.16/0001-xen-fig-geneneration-4.16.patch
 delete mode 100644 pkgs/applications/virtualization/xen/4.17/0000-xen-ipxe-src-4.17.patch
 delete mode 100644 pkgs/applications/virtualization/xen/4.17/0001-xen-fig-geneneration-4.17.patch
 delete mode 100644 pkgs/applications/virtualization/xen/4.18/0000-xen-ipxe-src-4.18.patch
 delete mode 100644 pkgs/applications/virtualization/xen/4.18/0001-xen-fig-geneneration-4.18.patch
 delete mode 100644 pkgs/applications/virtualization/xen/4.19/0000-xen-ipxe-src-4.19.patch
 delete mode 100644 pkgs/applications/virtualization/xen/4.19/0001-xen-fig-geneneration-4.19.patch
 create mode 100644 pkgs/applications/virtualization/xen/generic/0000-xen-ipxe-src-generic.patch

diff --git a/pkgs/applications/virtualization/xen/4.16/0000-xen-ipxe-src-4.16.patch b/pkgs/applications/virtualization/xen/4.16/0000-xen-ipxe-src-4.16.patch
deleted file mode 100644
index d96023d1946a..000000000000
--- a/pkgs/applications/virtualization/xen/4.16/0000-xen-ipxe-src-4.16.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-Hack to make etherboot use pre-fetched iPXE.
-
-diff --git a/tools/firmware/etherboot/Makefile b/tools/firmware/etherboot/Makefile
-index ed9e11305f..979a3acea8 100644
---- a/tools/firmware/etherboot/Makefile
-+++ b/tools/firmware/etherboot/Makefile
-@@ -16,6 +16,7 @@ IPXE_TARBALL_URL ?= $(XEN_EXTFILES_URL)/ipxe-git-$(IPXE_GIT_TAG).tar.gz
-
- D=ipxe
- T=ipxe.tar.gz
-+G=ipxe.git
-
- ROMS = $(addprefix $D/src/bin/, $(addsuffix .rom, $(ETHERBOOT_NICS)))
- ROM = $D/src/bin/ipxe.bin
-@@ -41,9 +42,9 @@ $T:
- 	fi
- 	mv _$T $T
-
--$D/src/arch/i386/Makefile: $T Config
--	rm -rf $D
--	gzip -dc $T | tar xf -
-+$D/src/arch/i386/Makefile: $G Config
-+	mkdir $D
-+	cp -a $G/* $D
- 	for i in $$(cat patches/series) ; do                 \
- 	    patch -d $D -p1 --quiet <patches/$$i || exit 1 ; \
- 	done
diff --git a/pkgs/applications/virtualization/xen/4.16/0001-xen-fig-geneneration-4.16.patch b/pkgs/applications/virtualization/xen/4.16/0001-xen-fig-geneneration-4.16.patch
deleted file mode 100644
index 1d814b562a17..000000000000
--- a/pkgs/applications/virtualization/xen/4.16/0001-xen-fig-geneneration-4.16.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Remove a pipe that was causing SIGPIPE
-issues on overloaded Hydra machines.
-
-diff --git a/docs/figs/Makefile b/docs/figs/Makefile
-index e128a4364f..943f745dda 100644
---- a/docs/figs/Makefile
-+++ b/docs/figs/Makefile
-@@ -8,7 +8,7 @@ TARGETS= network-bridge.png network-basic.png
- all: $(TARGETS)
- 
- %.png:	%.fig
--	$(FIG2DEV) -L png $< >$@.tmp
-+	$(FIG2DEV) -L png $< $@.tmp
- 	mv -f $@.tmp $@
- 
- clean:
diff --git a/pkgs/applications/virtualization/xen/4.16/default.nix b/pkgs/applications/virtualization/xen/4.16/default.nix
index c87c29edb5b0..a4e601fdc10a 100644
--- a/pkgs/applications/virtualization/xen/4.16/default.nix
+++ b/pkgs/applications/virtualization/xen/4.16/default.nix
@@ -28,10 +28,7 @@ callPackage (import ../generic/default.nix {
     xen = {
       rev = "4b33780de790bd438dd7cbb6143b410d94f0f049";
       hash = "sha256-2kcmfKwBo3w1U5CSxLSYSteqvzcJaB+cA7keVb3amyA=";
-      patches = [
-        ./0000-xen-ipxe-src-4.16.patch
-        ./0001-xen-fig-geneneration-4.16.patch
-      ] ++ upstreamPatchList;
+      patches = [ ] ++ upstreamPatchList;
     };
     qemu = {
       rev = "c02cb236b5e4a76cf74e641cc35a0e3ebd3e52f3";
diff --git a/pkgs/applications/virtualization/xen/4.17/0000-xen-ipxe-src-4.17.patch b/pkgs/applications/virtualization/xen/4.17/0000-xen-ipxe-src-4.17.patch
deleted file mode 100644
index d96023d1946a..000000000000
--- a/pkgs/applications/virtualization/xen/4.17/0000-xen-ipxe-src-4.17.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-Hack to make etherboot use pre-fetched iPXE.
-
-diff --git a/tools/firmware/etherboot/Makefile b/tools/firmware/etherboot/Makefile
-index ed9e11305f..979a3acea8 100644
---- a/tools/firmware/etherboot/Makefile
-+++ b/tools/firmware/etherboot/Makefile
-@@ -16,6 +16,7 @@ IPXE_TARBALL_URL ?= $(XEN_EXTFILES_URL)/ipxe-git-$(IPXE_GIT_TAG).tar.gz
-
- D=ipxe
- T=ipxe.tar.gz
-+G=ipxe.git
-
- ROMS = $(addprefix $D/src/bin/, $(addsuffix .rom, $(ETHERBOOT_NICS)))
- ROM = $D/src/bin/ipxe.bin
-@@ -41,9 +42,9 @@ $T:
- 	fi
- 	mv _$T $T
-
--$D/src/arch/i386/Makefile: $T Config
--	rm -rf $D
--	gzip -dc $T | tar xf -
-+$D/src/arch/i386/Makefile: $G Config
-+	mkdir $D
-+	cp -a $G/* $D
- 	for i in $$(cat patches/series) ; do                 \
- 	    patch -d $D -p1 --quiet <patches/$$i || exit 1 ; \
- 	done
diff --git a/pkgs/applications/virtualization/xen/4.17/0001-xen-fig-geneneration-4.17.patch b/pkgs/applications/virtualization/xen/4.17/0001-xen-fig-geneneration-4.17.patch
deleted file mode 100644
index 1d814b562a17..000000000000
--- a/pkgs/applications/virtualization/xen/4.17/0001-xen-fig-geneneration-4.17.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Remove a pipe that was causing SIGPIPE
-issues on overloaded Hydra machines.
-
-diff --git a/docs/figs/Makefile b/docs/figs/Makefile
-index e128a4364f..943f745dda 100644
---- a/docs/figs/Makefile
-+++ b/docs/figs/Makefile
-@@ -8,7 +8,7 @@ TARGETS= network-bridge.png network-basic.png
- all: $(TARGETS)
- 
- %.png:	%.fig
--	$(FIG2DEV) -L png $< >$@.tmp
-+	$(FIG2DEV) -L png $< $@.tmp
- 	mv -f $@.tmp $@
- 
- clean:
diff --git a/pkgs/applications/virtualization/xen/4.17/default.nix b/pkgs/applications/virtualization/xen/4.17/default.nix
index b96fe5e51fc4..b1d97e824b7a 100644
--- a/pkgs/applications/virtualization/xen/4.17/default.nix
+++ b/pkgs/applications/virtualization/xen/4.17/default.nix
@@ -29,10 +29,7 @@ callPackage (import ../generic/default.nix {
     xen = {
       rev = "d530627aaa9b6e03c7f911434bb342fca3d13300";
       hash = "sha256-4ltQUzo4XPzGT/7fGt1hnNMqBQBVF7VP+WXD9ZaJcGo=";
-      patches = [
-        ./0000-xen-ipxe-src-4.17.patch
-        ./0001-xen-fig-geneneration-4.17.patch
-      ] ++ upstreamPatchList;
+      patches = [ ] ++ upstreamPatchList;
     };
     qemu = {
       rev = "ffb451126550b22b43b62fb8731a0d78e3376c03";
diff --git a/pkgs/applications/virtualization/xen/4.18/0000-xen-ipxe-src-4.18.patch b/pkgs/applications/virtualization/xen/4.18/0000-xen-ipxe-src-4.18.patch
deleted file mode 100644
index d96023d1946a..000000000000
--- a/pkgs/applications/virtualization/xen/4.18/0000-xen-ipxe-src-4.18.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-Hack to make etherboot use pre-fetched iPXE.
-
-diff --git a/tools/firmware/etherboot/Makefile b/tools/firmware/etherboot/Makefile
-index ed9e11305f..979a3acea8 100644
---- a/tools/firmware/etherboot/Makefile
-+++ b/tools/firmware/etherboot/Makefile
-@@ -16,6 +16,7 @@ IPXE_TARBALL_URL ?= $(XEN_EXTFILES_URL)/ipxe-git-$(IPXE_GIT_TAG).tar.gz
-
- D=ipxe
- T=ipxe.tar.gz
-+G=ipxe.git
-
- ROMS = $(addprefix $D/src/bin/, $(addsuffix .rom, $(ETHERBOOT_NICS)))
- ROM = $D/src/bin/ipxe.bin
-@@ -41,9 +42,9 @@ $T:
- 	fi
- 	mv _$T $T
-
--$D/src/arch/i386/Makefile: $T Config
--	rm -rf $D
--	gzip -dc $T | tar xf -
-+$D/src/arch/i386/Makefile: $G Config
-+	mkdir $D
-+	cp -a $G/* $D
- 	for i in $$(cat patches/series) ; do                 \
- 	    patch -d $D -p1 --quiet <patches/$$i || exit 1 ; \
- 	done
diff --git a/pkgs/applications/virtualization/xen/4.18/0001-xen-fig-geneneration-4.18.patch b/pkgs/applications/virtualization/xen/4.18/0001-xen-fig-geneneration-4.18.patch
deleted file mode 100644
index 1d814b562a17..000000000000
--- a/pkgs/applications/virtualization/xen/4.18/0001-xen-fig-geneneration-4.18.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Remove a pipe that was causing SIGPIPE
-issues on overloaded Hydra machines.
-
-diff --git a/docs/figs/Makefile b/docs/figs/Makefile
-index e128a4364f..943f745dda 100644
---- a/docs/figs/Makefile
-+++ b/docs/figs/Makefile
-@@ -8,7 +8,7 @@ TARGETS= network-bridge.png network-basic.png
- all: $(TARGETS)
- 
- %.png:	%.fig
--	$(FIG2DEV) -L png $< >$@.tmp
-+	$(FIG2DEV) -L png $< $@.tmp
- 	mv -f $@.tmp $@
- 
- clean:
diff --git a/pkgs/applications/virtualization/xen/4.18/default.nix b/pkgs/applications/virtualization/xen/4.18/default.nix
index ada750351937..39281f85cba3 100644
--- a/pkgs/applications/virtualization/xen/4.18/default.nix
+++ b/pkgs/applications/virtualization/xen/4.18/default.nix
@@ -29,10 +29,7 @@ callPackage (import ../generic/default.nix {
     xen = {
       rev = "d152a0424677d8b78e00ed1270a583c5dafff16f";
       hash = "sha256-pHCjj+Bcy4xQfB9xHU9fccFwVdP2DXrUhdszwGvrdmY=";
-      patches = [
-        ./0000-xen-ipxe-src-4.18.patch
-        ./0001-xen-fig-geneneration-4.18.patch
-      ] ++ upstreamPatchList;
+      patches = [ ] ++ upstreamPatchList;
     };
     qemu = {
       rev = "0df9387c8983e1b1e72d8c574356f572342c03e6";
diff --git a/pkgs/applications/virtualization/xen/4.19/0000-xen-ipxe-src-4.19.patch b/pkgs/applications/virtualization/xen/4.19/0000-xen-ipxe-src-4.19.patch
deleted file mode 100644
index d96023d1946a..000000000000
--- a/pkgs/applications/virtualization/xen/4.19/0000-xen-ipxe-src-4.19.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-Hack to make etherboot use pre-fetched iPXE.
-
-diff --git a/tools/firmware/etherboot/Makefile b/tools/firmware/etherboot/Makefile
-index ed9e11305f..979a3acea8 100644
---- a/tools/firmware/etherboot/Makefile
-+++ b/tools/firmware/etherboot/Makefile
-@@ -16,6 +16,7 @@ IPXE_TARBALL_URL ?= $(XEN_EXTFILES_URL)/ipxe-git-$(IPXE_GIT_TAG).tar.gz
-
- D=ipxe
- T=ipxe.tar.gz
-+G=ipxe.git
-
- ROMS = $(addprefix $D/src/bin/, $(addsuffix .rom, $(ETHERBOOT_NICS)))
- ROM = $D/src/bin/ipxe.bin
-@@ -41,9 +42,9 @@ $T:
- 	fi
- 	mv _$T $T
-
--$D/src/arch/i386/Makefile: $T Config
--	rm -rf $D
--	gzip -dc $T | tar xf -
-+$D/src/arch/i386/Makefile: $G Config
-+	mkdir $D
-+	cp -a $G/* $D
- 	for i in $$(cat patches/series) ; do                 \
- 	    patch -d $D -p1 --quiet <patches/$$i || exit 1 ; \
- 	done
diff --git a/pkgs/applications/virtualization/xen/4.19/0001-xen-fig-geneneration-4.19.patch b/pkgs/applications/virtualization/xen/4.19/0001-xen-fig-geneneration-4.19.patch
deleted file mode 100644
index 1d814b562a17..000000000000
--- a/pkgs/applications/virtualization/xen/4.19/0001-xen-fig-geneneration-4.19.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Remove a pipe that was causing SIGPIPE
-issues on overloaded Hydra machines.
-
-diff --git a/docs/figs/Makefile b/docs/figs/Makefile
-index e128a4364f..943f745dda 100644
---- a/docs/figs/Makefile
-+++ b/docs/figs/Makefile
-@@ -8,7 +8,7 @@ TARGETS= network-bridge.png network-basic.png
- all: $(TARGETS)
- 
- %.png:	%.fig
--	$(FIG2DEV) -L png $< >$@.tmp
-+	$(FIG2DEV) -L png $< $@.tmp
- 	mv -f $@.tmp $@
- 
- clean:
diff --git a/pkgs/applications/virtualization/xen/4.19/default.nix b/pkgs/applications/virtualization/xen/4.19/default.nix
index fc43e18faeab..99a4d6d6c674 100644
--- a/pkgs/applications/virtualization/xen/4.19/default.nix
+++ b/pkgs/applications/virtualization/xen/4.19/default.nix
@@ -28,10 +28,7 @@ callPackage (import ../generic/default.nix {
     xen = {
       rev = "026c9fa29716b0ff0f8b7c687908e71ba29cf239";
       hash = "sha256-Q6x+2fZ4ITBz6sKICI0NHGx773Rc919cl+wzI89UY+Q=";
-      patches = [
-        ./0000-xen-ipxe-src-4.19.patch
-        ./0001-xen-fig-geneneration-4.19.patch
-      ] ++ upstreamPatchList;
+      patches = [ ] ++ upstreamPatchList;
     };
     qemu = {
       rev = "0df9387c8983e1b1e72d8c574356f572342c03e6";
diff --git a/pkgs/applications/virtualization/xen/generic/0000-xen-ipxe-src-generic.patch b/pkgs/applications/virtualization/xen/generic/0000-xen-ipxe-src-generic.patch
new file mode 100644
index 000000000000..d96023d1946a
--- /dev/null
+++ b/pkgs/applications/virtualization/xen/generic/0000-xen-ipxe-src-generic.patch
@@ -0,0 +1,27 @@
+Hack to make etherboot use pre-fetched iPXE.
+
+diff --git a/tools/firmware/etherboot/Makefile b/tools/firmware/etherboot/Makefile
+index ed9e11305f..979a3acea8 100644
+--- a/tools/firmware/etherboot/Makefile
++++ b/tools/firmware/etherboot/Makefile
+@@ -16,6 +16,7 @@ IPXE_TARBALL_URL ?= $(XEN_EXTFILES_URL)/ipxe-git-$(IPXE_GIT_TAG).tar.gz
+
+ D=ipxe
+ T=ipxe.tar.gz
++G=ipxe.git
+
+ ROMS = $(addprefix $D/src/bin/, $(addsuffix .rom, $(ETHERBOOT_NICS)))
+ ROM = $D/src/bin/ipxe.bin
+@@ -41,9 +42,9 @@ $T:
+ 	fi
+ 	mv _$T $T
+
+-$D/src/arch/i386/Makefile: $T Config
+-	rm -rf $D
+-	gzip -dc $T | tar xf -
++$D/src/arch/i386/Makefile: $G Config
++	mkdir $D
++	cp -a $G/* $D
+ 	for i in $$(cat patches/series) ; do                 \
+ 	    patch -d $D -p1 --quiet <patches/$$i || exit 1 ; \
+ 	done
diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index e73198e83385..fbd343ce057d 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -58,8 +58,6 @@ versionDefinition:
   binutils-unwrapped,
 
   # Documentation
-  fig2dev,
-  imagemagick,
   pandoc,
 
   # Scripts
@@ -333,16 +331,17 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (pkg.xen) hash;
   };
 
-  # Gets the patches from the pkg.xen.patches attribute from the versioned files.
-  patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.xen) pkg.xen.patches;
+  patches =
+    # Generic Xen patches that apply to all Xen versions.
+    [ ./0000-xen-ipxe-src-generic.patch ]
+    # Gets the patches from the pkg.xen.patches attribute from the versioned files.
+    ++ lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.xen) pkg.xen.patches;
 
   nativeBuildInputs =
     [
       autoPatchelfHook
       bison
       cmake
-      fig2dev
-      imagemagick # Causes build failures in Hydra related to fig generation if not included.
       flex
       pandoc
       pkg-config
