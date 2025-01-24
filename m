From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_libspelling:_0.4.5_=E2=86=92_0.4.6?=
Date: Fri, 24 Jan 2025 01:23:56 +0000
Message-ID: <376278.patch.f0355ebdced1@nixpkgs.nixlore.dev>
In-Reply-To: <376278@nixpkgs.nixlore.dev>
References: <376278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376278/commits/f0355ebdced1d6460d7bbafb6e3a1d45a09c24f8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libspelling/-/compare/0.4.5...0.4.6
---
 pkgs/by-name/li/libspelling/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libspelling/package.nix b/pkgs/by-name/li/libspelling/package.nix
index 15d226079e31..2c818931128a 100644
--- a/pkgs/by-name/li/libspelling/package.nix
+++ b/pkgs/by-name/li/libspelling/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchurl,
   meson,
   ninja,
   pkg-config,
@@ -17,9 +17,9 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libspelling";
-  version = "0.4.5";
+  version = "0.4.6";
 
   outputs = [
     "out"
@@ -27,12 +27,9 @@ stdenv.mkDerivation rec {
     "devdoc"
   ];
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "libspelling";
-    rev = version;
-    hash = "sha256-+WjhBg98s5RxQfd85FtMNuoVWjw9Hap9yDqnpYNAGgw=";
+  src = fetchurl {
+    url = "mirror://gnome/sources/libspelling/${lib.versions.majorMinor finalAttrs.version}/libspelling-${finalAttrs.version}.tar.xz";
+    hash = "sha256-MkiptTNuovcn0tuRLS8Ag6zMBQXOcHZ5s9m4JmwBAfU=";
   };
 
   nativeBuildInputs = [
@@ -69,4 +66,4 @@ stdenv.mkDerivation rec {
     changelog = "https://gitlab.gnome.org/GNOME/libspelling/-/raw/${version}/NEWS";
     maintainers = with maintainers; [ chuangzhu ] ++ teams.gnome.members;
   };
-}
+})
