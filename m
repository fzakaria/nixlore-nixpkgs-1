From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/7]_epiphany:_48.3_=E2=86=92_48.5?=
Date: Sat, 28 Jun 2025 10:41:12 +0000
Message-ID: <420737.patch.92f7e7a6a7dc@nixpkgs.nixlore.dev>
In-Reply-To: <420737@nixpkgs.nixlore.dev>
References: <420737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420737/commits/92f7e7a6a7dc90cf2a3781bb5f2eba0c99a13679
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/epiphany/-/compare/48.3...48.5
---
 pkgs/by-name/ep/epiphany/package.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 6ac61bc3b2f5..f837c1c53e70 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -5,7 +5,6 @@
   ninja,
   gettext,
   fetchurl,
-  fetchpatch,
   pkg-config,
   gtk4,
   glib,
@@ -38,29 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epiphany";
-  version = "48.3";
+  version = "48.5";
 
   src = fetchurl {
     url = "mirror://gnome/sources/epiphany/${lib.versions.major finalAttrs.version}/epiphany-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2ilT5+K3O/dHPAozl5EE15NieVKV6qCio46hiFN9rxM=";
+    hash = "sha256-D2ZVKtZZPHlSo93uW/UVZWyMQ0hxB22fGpGnr5NGsbQ=";
   };
 
-  patches = [
-    # shell: Fix startup crash on Pantheon
-    # https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/1818
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/da4437beb7f1fbc9c2fa3d4629b8c826d484835e.patch";
-      hash = "sha256-meufd5gnhLcK0dgIXEMDnid9e1R2M1D3jZ9Yoh6YobM=";
-    })
-
-    # action-bar-end: Fix startup crash on Pantheon
-    # https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/1819
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/d69866854b315123c8832fae58c6de008da20ea0.patch";
-      hash = "sha256-GnZQC4rtBYRr+x9mF8pCFDcDOjEJj+27ECdXBNL42kQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     desktop-file-utils
     gettext
