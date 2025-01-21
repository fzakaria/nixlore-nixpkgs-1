From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libgda5: Rename from libgda
Date: Tue, 21 Jan 2025 00:58:01 +0000
Message-ID: <375415.patch.ae413fa29da3@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/ae413fa29da35980c2e274319eea672365b02af0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is dead, let’s stop making it look like the default.
---
 pkgs/by-name/li/libgdamm/package.nix          |   4 +-
 pkgs/by-name/pl/planner/package.nix           |   4 +-
 pkgs/by-name/se/sequeler/package.nix          |   4 +-
 pkgs/development/libraries/libgda/5.x.nix     | 119 ++++++++++++++++++
 pkgs/development/libraries/libgda/default.nix | 118 -----------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 +-
 7 files changed, 127 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/development/libraries/libgda/5.x.nix
 delete mode 100644 pkgs/development/libraries/libgda/default.nix

diff --git a/pkgs/by-name/li/libgdamm/package.nix b/pkgs/by-name/li/libgdamm/package.nix
index 074a8167e9a0..02b5014e4741 100644
--- a/pkgs/by-name/li/libgdamm/package.nix
+++ b/pkgs/by-name/li/libgdamm/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   glibmm,
-  libgda,
+  libgda5,
   libxml2,
   gnome,
   mysqlSupport ? false,
@@ -12,7 +12,7 @@
 }:
 
 let
-  gda = libgda.override {
+  gda = libgda5.override {
     inherit mysqlSupport postgresSupport;
   };
 in
diff --git a/pkgs/by-name/pl/planner/package.nix b/pkgs/by-name/pl/planner/package.nix
index 24b026d257d1..4539fa878bda 100644
--- a/pkgs/by-name/pl/planner/package.nix
+++ b/pkgs/by-name/pl/planner/package.nix
@@ -6,7 +6,7 @@
   gsettings-desktop-schemas,
   glib,
   gtk3,
-  libgda,
+  libgda5,
   libxml2,
   libxslt,
   makeWrapper,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libgda
+    libgda5
     libxml2
     libxslt
     glib
diff --git a/pkgs/by-name/se/sequeler/package.nix b/pkgs/by-name/se/sequeler/package.nix
index 798b8503ad6a..bff7c1c6bab3 100644
--- a/pkgs/by-name/se/sequeler/package.nix
+++ b/pkgs/by-name/se/sequeler/package.nix
@@ -15,7 +15,7 @@
   gtk3,
   glib,
   libgee,
-  libgda,
+  libgda5,
   gtksourceview,
   libxml2,
   libsecret,
@@ -23,7 +23,7 @@
 }:
 
 let
-  sqlGda = libgda.override {
+  sqlGda = libgda5.override {
     mysqlSupport = true;
     postgresSupport = true;
   };
diff --git a/pkgs/development/libraries/libgda/5.x.nix b/pkgs/development/libraries/libgda/5.x.nix
new file mode 100644
index 000000000000..6c58fd6e5c6d
--- /dev/null
+++ b/pkgs/development/libraries/libgda/5.x.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  intltool,
+  itstool,
+  libxml2,
+  gtk3,
+  openssl,
+  gnome,
+  gobject-introspection,
+  vala,
+  libgee,
+  fetchpatch,
+  autoreconfHook,
+  gtk-doc,
+  autoconf-archive,
+  yelp-tools,
+  mysqlSupport ? false,
+  libmysqlclient,
+  postgresSupport ? false,
+  postgresql,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libgda";
+  version = "5.2.10";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/libgda/${lib.versions.majorMinor version}/libgda-${version}.tar.xz";
+    hash = "sha256-1j1l4dwjgw6w4d1v4bl5a4kwyj7bcih8mj700ywm7xakh1xxyv3g";
+  };
+
+  patches = [
+    # fix compile error with mysql
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/libgda/-/commit/9859479884fad5f39e6c37e8995e57c28b11b1b9.diff";
+      hash = "sha256-G2PS8LkUXj7deofEn8lgpEMbYg4RLB5injS9VRizGpU=";
+    })
+    (fetchpatch {
+      name = "CVE-2021-39359.patch";
+      url = "https://src.fedoraproject.org/rpms/libgda5/raw/72bb769f12e861e27e883dac5fab34f1ba4bd97e/f/bebdffb4de586fb43fd07ac549121f4b22f6812d.patch";
+      hash = "sha256-hIKuY5NEqOzntdlLb541bA4xZU5ypTRmV1u765K6KbM=";
+    })
+
+    # Fix configure detection of features with c99.
+    ./0001-gcc14-fix.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    itstool
+    gobject-introspection
+    vala
+    autoreconfHook
+    gtk-doc
+    autoconf-archive
+    yelp-tools
+  ];
+
+  buildInputs =
+    [
+      gtk3
+      openssl
+      libgee
+    ]
+    ++ lib.optionals mysqlSupport [
+      libmysqlclient
+    ]
+    ++ lib.optionals postgresSupport [
+      postgresql
+    ];
+
+  propagatedBuildInputs = [
+    libxml2
+  ];
+
+  configureFlags = [
+    "--with-mysql=${if mysqlSupport then "yes" else "no"}"
+    "--with-postgres=${if postgresSupport then "yes" else "no"}"
+
+    # macOS builds use the sqlite source code that comes with libgda,
+    # as opposed to using the system or brewed sqlite3, which is not supported on macOS,
+    # as mentioned in https://github.com/GNOME/libgda/blob/95eeca4b0470f347c645a27f714c62aa6e59f820/libgda/sqlite/README#L31,
+    # which references the paper https://web.archive.org/web/20100610151539/http://lattice.umiacs.umd.edu/files/functions_tr.pdf
+    # See also https://github.com/Homebrew/homebrew-core/blob/104f9ecd02854a82372b64d63d41356555378a52/Formula/libgda.rb
+    "--enable-system-sqlite=${if stdenv.hostPlatform.isDarwin then "no" else "yes"}"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
+  enableParallelBuilding = true;
+
+  hardeningDisable = [ "format" ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libgda";
+      attrPath = "libgda5";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "Database access library";
+    homepage = "https://www.gnome-db.org/";
+    license = with lib.licenses; [
+      # library
+      lgpl2Plus
+      # CLI tools
+      gpl2Plus
+    ];
+    maintainers = lib.teams.gnome.members;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
deleted file mode 100644
index f3239b80c5c3..000000000000
--- a/pkgs/development/libraries/libgda/default.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  intltool,
-  itstool,
-  libxml2,
-  gtk3,
-  openssl,
-  gnome,
-  gobject-introspection,
-  vala,
-  libgee,
-  fetchpatch,
-  autoreconfHook,
-  gtk-doc,
-  autoconf-archive,
-  yelp-tools,
-  mysqlSupport ? false,
-  libmysqlclient,
-  postgresSupport ? false,
-  postgresql,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libgda";
-  version = "5.2.10";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-b2zfe4BT9VO5B+DIimBk60jPJ1GFLrJDI9zwJ3kjNMg=";
-  };
-
-  patches = [
-    # fix compile error with mysql
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/libgda/-/commit/9859479884fad5f39e6c37e8995e57c28b11b1b9.diff";
-      hash = "sha256-G2PS8LkUXj7deofEn8lgpEMbYg4RLB5injS9VRizGpU=";
-    })
-    (fetchpatch {
-      name = "CVE-2021-39359.patch";
-      url = "https://src.fedoraproject.org/rpms/libgda5/raw/72bb769f12e861e27e883dac5fab34f1ba4bd97e/f/bebdffb4de586fb43fd07ac549121f4b22f6812d.patch";
-      hash = "sha256-hIKuY5NEqOzntdlLb541bA4xZU5ypTRmV1u765K6KbM=";
-    })
-
-    # Fix configure detection of features with c99.
-    ./0001-gcc14-fix.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    itstool
-    gobject-introspection
-    vala
-    autoreconfHook
-    gtk-doc
-    autoconf-archive
-    yelp-tools
-  ];
-
-  buildInputs =
-    [
-      gtk3
-      openssl
-      libgee
-    ]
-    ++ lib.optionals mysqlSupport [
-      libmysqlclient
-    ]
-    ++ lib.optionals postgresSupport [
-      postgresql
-    ];
-
-  propagatedBuildInputs = [
-    libxml2
-  ];
-
-  configureFlags = [
-    "--with-mysql=${if mysqlSupport then "yes" else "no"}"
-    "--with-postgres=${if postgresSupport then "yes" else "no"}"
-
-    # macOS builds use the sqlite source code that comes with libgda,
-    # as opposed to using the system or brewed sqlite3, which is not supported on macOS,
-    # as mentioned in https://github.com/GNOME/libgda/blob/95eeca4b0470f347c645a27f714c62aa6e59f820/libgda/sqlite/README#L31,
-    # which references the paper https://web.archive.org/web/20100610151539/http://lattice.umiacs.umd.edu/files/functions_tr.pdf
-    # See also https://github.com/Homebrew/homebrew-core/blob/104f9ecd02854a82372b64d63d41356555378a52/Formula/libgda.rb
-    "--enable-system-sqlite=${if stdenv.hostPlatform.isDarwin then "no" else "yes"}"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
-  enableParallelBuilding = true;
-
-  hardeningDisable = [ "format" ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "Database access library";
-    homepage = "https://www.gnome-db.org/";
-    license = with lib.licenses; [
-      # library
-      lgpl2Plus
-      # CLI tools
-      gpl2Plus
-    ];
-    maintainers = lib.teams.gnome.members;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f331974c7000..19873525eed0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -676,6 +676,7 @@ mapAliases {
   libbitcoin-protocol = throw "libbitcoin-protocol has been removed as it required an obsolete version of Boost and had no maintainer in Nixpkgs"; # Added 2024-11-24
   libdwg = throw "libdwg has been removed as upstream is unmaintained, the code doesn't build without significant patches, and the package had no reverse dependencies"; # Added 2024-12-28
   libgcrypt_1_8 = throw "'libgcrypt_1_8' is end-of-life. Consider using 'libgcrypt' instead"; # Added 2025-01-05
+  libgda = lib.warnOnInstantiate "‘libgda’ has been renamed to ‘libgda5’" libgda5; # Added 2025-01-21
   libgme = game-music-emu; # Added 2022-07-20
   libgnome-keyring3 = libgnome-keyring; # Added 2024-06-22
   libgpgerror = throw "'libgpgerror' has been renamed to/replaced by 'libgpg-error'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41118a363d53..8de55942e23f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9546,7 +9546,7 @@ with pkgs;
     extraOnly = true;
   };
 
-  libgda = callPackage ../development/libraries/libgda { };
+  libgda5 = callPackage ../development/libraries/libgda/5.x.nix { };
 
   libgda6 = callPackage ../development/libraries/libgda/6.x.nix { };
 
