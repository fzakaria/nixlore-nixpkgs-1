From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/5]_vte:_0.78.2_=E2=86=92_0.78.3?=
Date: Fri, 24 Jan 2025 01:23:54 +0000
Message-ID: <376278.patch.11785ebc7817@nixpkgs.nixlore.dev>
In-Reply-To: <376278@nixpkgs.nixlore.dev>
References: <376278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376278/commits/11785ebc7817b8e126d20e19b24c85f1f8fe1d82
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/vte/-/compare/0.78.2...0.78.3
---
 pkgs/by-name/vt/vte/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index 8d19671fc6c4..08aeea7a832a 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
+  fetchurl,
   fetchpatch,
   gettext,
   pkg-config,
@@ -34,19 +34,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vte";
-  version = "0.78.2";
+  version = "0.78.3";
 
   outputs = [
     "out"
     "dev"
   ] ++ lib.optional (gtkVersion != null) "devdoc";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "vte";
-    rev = finalAttrs.version;
-    hash = "sha256-ZUECInBRNYkXJtGveLq8SR6YdWqJA0y9UJSxmc8mVNk=";
+  src = fetchurl {
+    url = "mirror://gnome/sources/vte/${lib.versions.majorMinor finalAttrs.version}/vte-${finalAttrs.version}.tar.xz";
+    hash = "sha256-l+KsOie8V1U1iiI/VfWiUYZUqgNhv8YaGWwcLgh5jv8=";
   };
 
   patches = [
