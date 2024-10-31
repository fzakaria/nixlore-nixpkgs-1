From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serd: move to pkgs/by-name
Date: Thu, 31 Oct 2024 11:03:01 +0000
Message-ID: <352580.patch.beda46612acf@nixpkgs.nixlore.dev>
In-Reply-To: <352580@nixpkgs.nixlore.dev>
References: <352580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352580/commits/beda46612acfdff1ca6bd2c2bf20b21290c43136
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serd/package.nix            | 70 +++++++++++++++++++++
 pkgs/development/libraries/serd/default.nix | 70 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/se/serd/package.nix
 delete mode 100644 pkgs/development/libraries/serd/default.nix

diff --git a/pkgs/by-name/se/serd/package.nix b/pkgs/by-name/se/serd/package.nix
new file mode 100644
index 000000000000..750591e0f2e2
--- /dev/null
+++ b/pkgs/by-name/se/serd/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  doxygen,
+  mandoc,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  sphinx,
+  sphinxygen,
+  writeScript,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "serd";
+  version = "0.32.2";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://download.drobilla.net/${pname}-${version}.tar.xz";
+    hash = "sha256-333CyW8rod7P11bkWOBh3tfYFY0lVVTnaTSDrAljxWs=";
+  };
+
+  nativeBuildInputs = [
+    doxygen
+    mandoc
+    meson
+    ninja
+    pkg-config
+    python3
+    sphinx
+    sphinxygen
+  ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  passthru = {
+    updateScript = writeScript "update-poke" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+      set -eu -o pipefail
+
+      # Expect the text in format of 'download.drobilla.net/serd-0.30.16.tar.xz">'
+      new_version="$(curl -s https://drobilla.net/category/serd/ |
+          pcregrep -o1 'download.drobilla.net/serd-([0-9.]+).tar.xz' |
+          head -n1)"
+      update-source-version ${pname} "$new_version"
+    '';
+  };
+
+  meta = {
+    description = "Lightweight C library for RDF syntax which supports reading and writing Turtle and NTriples";
+    homepage = "https://drobilla.net/software/serd";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ samueltardieu ];
+    mainProgram = "serdi";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/serd/default.nix b/pkgs/development/libraries/serd/default.nix
deleted file mode 100644
index 750591e0f2e2..000000000000
--- a/pkgs/development/libraries/serd/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  doxygen,
-  mandoc,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  sphinx,
-  sphinxygen,
-  writeScript,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "serd";
-  version = "0.32.2";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://download.drobilla.net/${pname}-${version}.tar.xz";
-    hash = "sha256-333CyW8rod7P11bkWOBh3tfYFY0lVVTnaTSDrAljxWs=";
-  };
-
-  nativeBuildInputs = [
-    doxygen
-    mandoc
-    meson
-    ninja
-    pkg-config
-    python3
-    sphinx
-    sphinxygen
-  ];
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  passthru = {
-    updateScript = writeScript "update-poke" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
-
-      set -eu -o pipefail
-
-      # Expect the text in format of 'download.drobilla.net/serd-0.30.16.tar.xz">'
-      new_version="$(curl -s https://drobilla.net/category/serd/ |
-          pcregrep -o1 'download.drobilla.net/serd-([0-9.]+).tar.xz' |
-          head -n1)"
-      update-source-version ${pname} "$new_version"
-    '';
-  };
-
-  meta = {
-    description = "Lightweight C library for RDF syntax which supports reading and writing Turtle and NTriples";
-    homepage = "https://drobilla.net/software/serd";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ samueltardieu ];
-    mainProgram = "serdi";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 278248c00695..11d30b5a174f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22832,8 +22832,6 @@ with pkgs;
 
   seasocks = callPackage ../development/libraries/seasocks { };
 
-  serd = callPackage ../development/libraries/serd { };
-
   serf = callPackage ../development/libraries/serf { };
 
   sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
