From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spatialite_tools: rename package to spatialite-tools
Date: Thu, 06 Feb 2025 14:19:16 +0000
Message-ID: <379845.patch.c59f85e660f3@nixpkgs.nixlore.dev>
In-Reply-To: <379845@nixpkgs.nixlore.dev>
References: <379845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379845/commits/c59f85e660f352570910c4d1ae31c164a9a63c60
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spatialite-tools/package.nix | 73 ++++++++++++++++++++
 pkgs/by-name/sp/spatialite_tools/package.nix | 73 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 74 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/sp/spatialite-tools/package.nix
 delete mode 100644 pkgs/by-name/sp/spatialite_tools/package.nix

diff --git a/pkgs/by-name/sp/spatialite-tools/package.nix b/pkgs/by-name/sp/spatialite-tools/package.nix
new file mode 100644
index 000000000000..b19c2f08a648
--- /dev/null
+++ b/pkgs/by-name/sp/spatialite-tools/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  freexl,
+  geos,
+  expat,
+  librttopo,
+  libspatialite,
+  libxml2,
+  libz,
+  minizip,
+  proj,
+  readosm,
+  sqlite,
+  testers,
+  spatialite-tools,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "spatialite-tools";
+  version = "5.1.0a";
+
+  src = fetchurl {
+    url = "https://www.gaia-gis.it/gaia-sins/spatialite-tools-sources/spatialite-tools-${version}.tar.gz";
+    hash = "sha256-EZ40dY6AiM27Q+2BtKbq6ojHZLC32hkAGlUUslRVAc4=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    expat
+    freexl
+    geos
+    librttopo
+    libspatialite
+    libxml2
+    libz
+    minizip
+    proj
+    readosm
+    sqlite
+  ];
+
+  env = {
+    NIX_LDFLAGS = toString [
+      "-lxml2"
+      (lib.optionalString stdenv.hostPlatform.isDarwin "-liconv")
+    ];
+  };
+
+  enableParallelBuilding = true;
+
+  passthru.tests.version = testers.testVersion {
+    package = spatialite-tools;
+    command = "! spatialite_tool --version";
+    version = "${libspatialite.version}";
+  };
+
+  meta = {
+    description = "Complete sqlite3-compatible CLI front-end for libspatialite";
+    homepage = "https://www.gaia-gis.it/fossil/spatialite-tools";
+    license = with lib.licenses; [
+      mpl11
+      gpl2Plus
+      lgpl21Plus
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ dotlambda ]);
+    mainProgram = "spatialite_tool";
+  };
+}
diff --git a/pkgs/by-name/sp/spatialite_tools/package.nix b/pkgs/by-name/sp/spatialite_tools/package.nix
deleted file mode 100644
index 958c5f845ac5..000000000000
--- a/pkgs/by-name/sp/spatialite_tools/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  freexl,
-  geos,
-  expat,
-  librttopo,
-  libspatialite,
-  libxml2,
-  libz,
-  minizip,
-  proj,
-  readosm,
-  sqlite,
-  testers,
-  spatialite_tools,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "spatialite-tools";
-  version = "5.1.0a";
-
-  src = fetchurl {
-    url = "https://www.gaia-gis.it/gaia-sins/spatialite-tools-sources/spatialite-tools-${version}.tar.gz";
-    hash = "sha256-EZ40dY6AiM27Q+2BtKbq6ojHZLC32hkAGlUUslRVAc4=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    expat
-    freexl
-    geos
-    librttopo
-    libspatialite
-    libxml2
-    libz
-    minizip
-    proj
-    readosm
-    sqlite
-  ];
-
-  env = {
-    NIX_LDFLAGS = toString [
-      "-lxml2"
-      (lib.optionalString stdenv.hostPlatform.isDarwin "-liconv")
-    ];
-  };
-
-  enableParallelBuilding = true;
-
-  passthru.tests.version = testers.testVersion {
-    package = spatialite_tools;
-    command = "! spatialite_tool --version";
-    version = "${libspatialite.version}";
-  };
-
-  meta = {
-    description = "Complete sqlite3-compatible CLI front-end for libspatialite";
-    homepage = "https://www.gaia-gis.it/fossil/spatialite-tools";
-    license = with lib.licenses; [
-      mpl11
-      gpl2Plus
-      lgpl21Plus
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ dotlambda ]);
-    mainProgram = "spatialite_tool";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c60b89cd4649..68e65cd3d308 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1287,6 +1287,7 @@ mapAliases {
   SPAdes = spades; # Added 2024-06-12
   spark2014 = gnatprove; # Added 2024-02-25
   spatialite_gui = throw "spatialite_gui has been renamed to spatialite-gui"; # Added 2025-01-12
+  spatialite_tools = throw "spatialite_tools has been renamed to spatialite-tools"; # Added 2025-02-06
 
   # Added 2020-02-10
   sourceHanSansPackages = {
