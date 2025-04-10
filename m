From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: 1.34.0 -> 1.36.0
Date: Thu, 10 Apr 2025 21:29:17 +0000
Message-ID: <397813.patch.03a2525fce4c@nixpkgs.nixlore.dev>
In-Reply-To: <397813@nixpkgs.nixlore.dev>
References: <397813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397813/commits/03a2525fce4c5d52aea6fedd79afd3a95353cc77
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/linux-mobile-broadband/libqmi/blob/1.36.0/NEWS
---
 .../li/libqmi/build_doc_deps_by_default.patch        | 12 ------------
 pkgs/by-name/li/libqmi/package.nix                   |  8 ++------
 2 files changed, 2 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch

diff --git a/pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch b/pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch
deleted file mode 100644
index f9ffbb589bf7..000000000000
--- a/pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/docs/reference/libqmi-glib/meson.build b/docs/reference/libqmi-glib/meson.build
-index 2f5cfc3..14e1aea 100644
---- a/docs/reference/libqmi-glib/meson.build
-+++ b/docs/reference/libqmi-glib/meson.build
-@@ -57,6 +57,7 @@ sections_txt = custom_target(
-   capture: true,
-   command: [find_program('cat'), '@INPUT@'] + gen_sections,
-   depends: gen_sections_deps,
-+  build_by_default: true,
- )
- 
- version_xml = configure_file(
diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index daa61c7d3a1e..d26536cf25a5 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libqmi";
-  version = "1.34.0";
+  version = "1.36.0";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "mobile-broadband";
     repo = "libqmi";
     rev = version;
-    hash = "sha256-l9ev9ZOWicVNZ/Wj//KNd3NHcefIrLVriqJhEpwWvtQ=";
+    hash = "sha256-cGNnw0vO/Hr9o/eIf6lLTsoGiEkTvZiArgO7tAc208U=";
   };
 
   nativeBuildInputs =
@@ -88,10 +88,6 @@ stdenv.mkDerivation rec {
   ];
 
   doCheck = true;
-  patches = [
-    # https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/issues/124
-    ./build_doc_deps_by_default.patch
-  ];
 
   postPatch = ''
     patchShebangs \
