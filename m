From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinysparql: 3.8.0 -> 3.8.1
Date: Sun, 01 Dec 2024 23:27:03 +0000
Message-ID: <360900.patch.adaeb12c43fa@nixpkgs.nixlore.dev>
In-Reply-To: <360900@nixpkgs.nixlore.dev>
References: <360900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360900/commits/adaeb12c43fa2fea16222d4cc88a088b8d5b130c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/tinysparql/-/blob/3.8.1/NEWS
(cherry picked from commit ecf9fa6bc5d8a6d32f557485ecd4e26a6429eae6)
---
 pkgs/by-name/ti/tinysparql/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index 240dbf789f57..b9b284dc27a9 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -1,6 +1,5 @@
 { stdenv
 , lib
-, fetchpatch2
 , fetchurl
 , gettext
 , meson
@@ -35,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinysparql";
-  version = "3.8.0";
+  version = "3.8.1";
 
   outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = with finalAttrs; "mirror://gnome/sources/tinysparql/${lib.versions.majorMinor version}/tinysparql-${version}.tar.xz";
-    hash = "sha256-wPzad1IPUxVIsjlRN9zRk+6c3l4iLTydJz8DDRdipQQ=";
+    hash = "sha256-U+BK3R7LTQjKoTF/R3/fDnFI6qxUYoMfI3SIAJL/spU=";
   };
 
   strictDeps = true;
@@ -107,14 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsystemd_user_services=false"
   ];
 
-  patches = [
-    # https://gitlab.gnome.org/GNOME/tinysparql/-/merge_requests/730
-    (fetchpatch2 {
-      url = "https://gitlab.gnome.org/GNOME/tinysparql/commit/12ed969913cb579f638fa0aa0853aeb6c6c6f536.patch";
-      hash = "sha256-jyx9hdWUUxfCSTGn7lZL4RUiQAF4pkf4gfCP8g9Ep3U=";
-    })
-  ];
-
   doCheck = true;
 
   postPatch = ''
