From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] seafile-server: fix cross build
Date: Wed, 22 Jan 2025 21:29:15 +0000
Message-ID: <375938.patch.500f8835bdf0@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/500f8835bdf0c5c562dfe9169e674775de5345aa
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seafile-server/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
index 0c030b9d8e27..c30fa38965a5 100644
--- a/pkgs/by-name/se/seafile-server/package.nix
+++ b/pkgs/by-name/se/seafile-server/package.nix
@@ -51,6 +51,10 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    python3
+    libsearpc # searpc-codegen.py
+    vala # valac
+    which
   ];
 
   buildInputs = [
@@ -64,8 +68,6 @@ stdenv.mkDerivation {
     fuse
     libarchive
     libjwt
-    which
-    vala
     libevhtp
     oniguruma
   ];
