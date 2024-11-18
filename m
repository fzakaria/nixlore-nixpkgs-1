From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] skawarePackages: split man page packages back out
Date: Mon, 18 Nov 2024 14:51:19 +0000
Message-ID: <356979.patch.9d6ec7ded670@nixpkgs.nixlore.dev>
In-Reply-To: <356979@nixpkgs.nixlore.dev>
References: <356979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356979/commits/9d6ec7ded670ba7eb448864b9849a8221c861c55
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These man pages are maintained by a different person as separate
packages, and aren’t necessarily released in lockstep with the
software they document, meaning they can be out of date and it
doesn’t make sense to couple them directly.

This change brings the build‐time closure of `execline` down from
426 packages to 367, which is a meaningful difference considering
it’s used as the default emulator for host platforms that can be
executed directly by a build platform.

We could include these as `passthru.man` for partial compatibility,
but it would still have the version mismatch issue, and wouldn’t
retain the same behaviour in all contexts, so I opted not to.

This reverts about half of commit
7cadc175919016d329c868915f1f1c42fc8fb817.
---
 .../build-skaware-package.nix                 | 21 ++-----------------
 pkgs/development/skaware-packages/default.nix | 11 +++++-----
 .../execline-man-pages/default.nix            | 13 ++++++++++++
 .../skaware-packages/execline/default.nix     | 12 -----------
 .../skaware-packages/s6-man-pages/default.nix |  9 ++++++++
 .../s6-networking-man-pages/default.nix       |  9 ++++++++
 .../s6-networking/default.nix                 |  8 -------
 .../s6-portable-utils-man-pages/default.nix   |  9 ++++++++
 .../s6-portable-utils/default.nix             |  8 -------
 .../s6-rc-man-pages/default.nix               |  9 ++++++++
 .../skaware-packages/s6-rc/default.nix        |  8 -------
 .../skaware-packages/s6/default.nix           |  8 -------
 12 files changed, 56 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/development/skaware-packages/execline-man-pages/default.nix
 create mode 100644 pkgs/development/skaware-packages/s6-man-pages/default.nix
 create mode 100644 pkgs/development/skaware-packages/s6-networking-man-pages/default.nix
 create mode 100644 pkgs/development/skaware-packages/s6-portable-utils-man-pages/default.nix
 create mode 100644 pkgs/development/skaware-packages/s6-rc-man-pages/default.nix

diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index abad54414566..93095665cdd4 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -6,8 +6,6 @@
 , version
   # : string
 , sha256 ? lib.fakeSha256
-  # : drv | null
-, manpages ? null
   # : string
 , description
   # : list Platform
@@ -66,15 +64,7 @@ stdenv.mkDerivation {
     inherit sha256;
   };
 
-  outputs =
-    if manpages == null
-    then outputs
-    else
-    assert (lib.assertMsg (!lib.elem "man" outputs) "If you pass `manpages` to `skawarePackages.buildPackage`, you cannot have a `man` output already!");
-    # insert as early as posible, but keep the first element
-    if lib.length outputs > 0
-    then [(lib.head outputs) "man"] ++ lib.tail outputs
-    else ["man"];
+  inherit outputs;
 
   dontDisableStatic = true;
   enableParallelBuilding = true;
@@ -108,13 +98,6 @@ stdenv.mkDerivation {
        docFiles = commonMetaFiles;
      }} $doc/share/doc/${pname}
 
-    ${if manpages == null
-      then ''echo "no manpages for this package"''
-      else ''
-        echo "copying manpages"
-        cp -vr ${manpages} $man
-      ''}
-
     ${postInstall}
   '';
 
@@ -122,7 +105,7 @@ stdenv.mkDerivation {
     ${cleanPackaging.checkForRemainingFiles}
   '';
 
-  passthru = passthru // (if manpages == null then {} else { inherit manpages; });
+  inherit passthru;
 
   meta = {
     homepage = "https://skarnet.org/software/${pname}/";
diff --git a/pkgs/development/skaware-packages/default.nix b/pkgs/development/skaware-packages/default.nix
index 4800b6e6a854..798ae11df5cb 100644
--- a/pkgs/development/skaware-packages/default.nix
+++ b/pkgs/development/skaware-packages/default.nix
@@ -10,6 +10,7 @@ lib.makeScope pkgs.newScope (self:
 
   # execline
   execline = callPackage ./execline { };
+  execline-man-pages = callPackage ./execline-man-pages { };
 
   # servers & tools
   mdevd = callPackage ./mdevd { };
@@ -31,10 +32,8 @@ lib.makeScope pkgs.newScope (self:
   s6-portable-utils = callPackage ./s6-portable-utils { };
   s6-rc = callPackage ./s6-rc { };
 
-  # manpages (DEPRECATED, they are added directly to the packages now)
-  execline-man-pages = self.execline.passthru.manpages;
-  s6-man-pages = self.s6.passthru.manpages;
-  s6-networking-man-pages = self.s6-networking.passthru.manpages;
-  s6-portable-utils-man-pages = self.s6-portable-utils.passthru.manpages;
-  s6-rc-man-pages = self.s6-rc.passthru.manpages;
+  s6-man-pages = callPackage ./s6-man-pages { };
+  s6-networking-man-pages = callPackage ./s6-networking-man-pages { };
+  s6-portable-utils-man-pages = callPackage ./s6-portable-utils-man-pages { };
+  s6-rc-man-pages = callPackage ./s6-rc-man-pages { };
 })
diff --git a/pkgs/development/skaware-packages/execline-man-pages/default.nix b/pkgs/development/skaware-packages/execline-man-pages/default.nix
new file mode 100644
index 000000000000..c5c97b9710c3
--- /dev/null
+++ b/pkgs/development/skaware-packages/execline-man-pages/default.nix
@@ -0,0 +1,13 @@
+{ lib, buildManPages }:
+
+# Maintainer of manpages uses following versioning scheme: for every
+# upstream $version he tags manpages release as ${version}.1, and,
+# in case of extra fixes to manpages, new tags in form ${version}.2,
+# ${version}.3 and so on are created.
+buildManPages {
+  pname = "execline-man-pages";
+  version = "2.9.6.1.1";
+  sha256 = "sha256-bj+74zTkGKLdLEb1k4iHfNI1lAuxLBASc5++m17Y0O8=";
+  description = "Port of the documentation for the execline suite to mdoc";
+  maintainers = [ lib.maintainers.sternenseemann ];
+}
diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index eb552cd23957..0552d2f5351c 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -10,18 +10,6 @@ in skawarePackages.buildPackage {
   # ATTN: also check whether there is a new manpages version
   sha256 = "sha256-dpGdYvLeTbGsSzpZ7rPg4JtivN2a3ROuPy2tJvjw5co=";
 
-  # Maintainer of manpages uses following versioning scheme: for every
-  # upstream $version he tags manpages release as ${version}.1, and,
-  # in case of extra fixes to manpages, new tags in form ${version}.2,
-  # ${version}.3 and so on are created.
-  manpages = skawarePackages.buildManPages {
-    pname = "execline-man-pages";
-    version = "2.9.6.1.1";
-    sha256 = "sha256-bj+74zTkGKLdLEb1k4iHfNI1lAuxLBASc5++m17Y0O8=";
-    description = "Port of the documentation for the execline suite to mdoc";
-    maintainers = [ lib.maintainers.sternenseemann ];
-  };
-
   description = "Small scripting language, to be used in place of a shell in non-interactive scripts";
 
   outputs = [ "bin" "lib" "dev" "doc" "out" ];
diff --git a/pkgs/development/skaware-packages/s6-man-pages/default.nix b/pkgs/development/skaware-packages/s6-man-pages/default.nix
new file mode 100644
index 000000000000..b81b59b30f13
--- /dev/null
+++ b/pkgs/development/skaware-packages/s6-man-pages/default.nix
@@ -0,0 +1,9 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-man-pages";
+  version = "2.13.0.0.1";
+  sha256 = "oZgyJ2mPxpgsV2Le29XM+NsjMhqvDQ70SUZ2gjYg5U8=";
+  description = "Port of the documentation for the s6 supervision suite to mdoc";
+  maintainers = [ lib.maintainers.sternenseemann ];
+}
diff --git a/pkgs/development/skaware-packages/s6-networking-man-pages/default.nix b/pkgs/development/skaware-packages/s6-networking-man-pages/default.nix
new file mode 100644
index 000000000000..d94a14e9d0b7
--- /dev/null
+++ b/pkgs/development/skaware-packages/s6-networking-man-pages/default.nix
@@ -0,0 +1,9 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-networking-man-pages";
+  version = "2.7.0.3.1";
+  sha256 = "9u2C1TF9vma+7Qo+00uZ6eOCn/9eMgKALgHDVgMcrfg=";
+  description = "Port of the documentation for the s6-networking suite to mdoc";
+  maintainers = [ lib.maintainers.sternenseemann ];
+}
diff --git a/pkgs/development/skaware-packages/s6-networking/default.nix b/pkgs/development/skaware-packages/s6-networking/default.nix
index b8c2c56a69e9..3886f9fa54c7 100644
--- a/pkgs/development/skaware-packages/s6-networking/default.nix
+++ b/pkgs/development/skaware-packages/s6-networking/default.nix
@@ -21,14 +21,6 @@ skawarePackages.buildPackage {
   version = "2.7.0.3";
   sha256 = "20EcVDcaF+19RUPdhs+VMM4l/PYkvvg64rV5Ug5ecL8=";
 
-  manpages = skawarePackages.buildManPages {
-    pname = "s6-networking-man-pages";
-    version = "2.7.0.3.1";
-    sha256 = "9u2C1TF9vma+7Qo+00uZ6eOCn/9eMgKALgHDVgMcrfg=";
-    description = "Port of the documentation for the s6-networking suite to mdoc";
-    maintainers = [ lib.maintainers.sternenseemann ];
-  };
-
   description = "Suite of small networking utilities for Unix systems";
 
   outputs = [ "bin" "lib" "dev" "doc" "out" ];
diff --git a/pkgs/development/skaware-packages/s6-portable-utils-man-pages/default.nix b/pkgs/development/skaware-packages/s6-portable-utils-man-pages/default.nix
new file mode 100644
index 000000000000..0a537ea2f9b3
--- /dev/null
+++ b/pkgs/development/skaware-packages/s6-portable-utils-man-pages/default.nix
@@ -0,0 +1,9 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-portable-utils-man-pages";
+  version = "2.3.0.2.2";
+  sha256 = "0zbxr6jqrx53z1gzfr31nm78wjfmyjvjx7216l527nxl9zn8nnv1";
+  description = "Port of the documentation for the s6-portable-utils suite to mdoc";
+  maintainers = [ lib.maintainers.somasis ];
+}
diff --git a/pkgs/development/skaware-packages/s6-portable-utils/default.nix b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
index 51fb31b574bf..5e20a7ce8d8a 100644
--- a/pkgs/development/skaware-packages/s6-portable-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
@@ -5,14 +5,6 @@ skawarePackages.buildPackage {
   version = "2.3.0.3";
   sha256 = "PkSSBV0WDCX7kBU/DvwnfX1Sv5gbvj6i6d/lHEk1Yf8=";
 
-  manpages = skawarePackages.buildManPages {
-    pname = "s6-portable-utils-man-pages";
-    version = "2.3.0.2.2";
-    sha256 = "0zbxr6jqrx53z1gzfr31nm78wjfmyjvjx7216l527nxl9zn8nnv1";
-    description = "Port of the documentation for the s6-portable-utils suite to mdoc";
-    maintainers = [ lib.maintainers.somasis ];
-  };
-
   description = "Set of tiny general Unix utilities optimized for simplicity and small size";
 
   outputs = [ "bin" "dev" "doc" "out" ];
diff --git a/pkgs/development/skaware-packages/s6-rc-man-pages/default.nix b/pkgs/development/skaware-packages/s6-rc-man-pages/default.nix
new file mode 100644
index 000000000000..36c4eba8e259
--- /dev/null
+++ b/pkgs/development/skaware-packages/s6-rc-man-pages/default.nix
@@ -0,0 +1,9 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-rc-man-pages";
+  version = "0.5.4.3.1";
+  sha256 = "Ywke3FG/xhhUd934auDB+iFRDCvy8IJs6IkirP6O/As=";
+  description = "mdoc(7) versions of the documentation for the s6-rc service manager";
+  maintainers = [ lib.maintainers.qyliss ];
+}
diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index dee9e4ed7209..648e91ed3087 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -5,14 +5,6 @@ skawarePackages.buildPackage {
   version = "0.5.4.3";
   sha256 = "4ycnlqlHkE3jerNOwQQw4mEHuO8FIQ2BBZyLNiA+ap8=";
 
-  manpages = skawarePackages.buildManPages {
-    pname = "s6-rc-man-pages";
-    version = "0.5.4.3.1";
-    sha256 = "Ywke3FG/xhhUd934auDB+iFRDCvy8IJs6IkirP6O/As=";
-    description = "mdoc(7) versions of the documentation for the s6-rc service manager";
-    maintainers = [ lib.maintainers.qyliss ];
-  };
-
   description = "Service manager for s6-based systems";
   platforms = lib.platforms.unix;
 
diff --git a/pkgs/development/skaware-packages/s6/default.nix b/pkgs/development/skaware-packages/s6/default.nix
index 188e33696c8f..b147c77e71d3 100644
--- a/pkgs/development/skaware-packages/s6/default.nix
+++ b/pkgs/development/skaware-packages/s6/default.nix
@@ -5,14 +5,6 @@ skawarePackages.buildPackage {
   version = "2.13.0.0";
   sha256 = "fkb49V2Auw4gJaZNXWSa9KSsIeNIAgyqrd4wul5bSDA=";
 
-  manpages = skawarePackages.buildManPages {
-    pname = "s6-man-pages";
-    version = "2.13.0.0.1";
-    sha256 = "oZgyJ2mPxpgsV2Le29XM+NsjMhqvDQ70SUZ2gjYg5U8=";
-    description = "Port of the documentation for the s6 supervision suite to mdoc";
-    maintainers = [ lib.maintainers.sternenseemann ];
-  };
-
   description = "skarnet.org's small & secure supervision software suite";
 
   # NOTE lib: cannot split lib from bin at the moment,
