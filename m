From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libpqxx: remove unnecessary CXXFLAGS, enable strictDeps
Date: Sat, 16 Nov 2024 09:16:00 +0000
Message-ID: <356414.patch.9b12a53eb60a@nixpkgs.nixlore.dev>
In-Reply-To: <356414@nixpkgs.nixlore.dev>
References: <356414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356414/commits/9b12a53eb60ac0909fbb6264486bf9600ff7eb38
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 pkgs/by-name/li/libpqxx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 73c7a2819aed..c7e64c3f3e4f 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -31,12 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   configureFlags = [
-    "--enable-shared --disable-documentation"
-  ];
-  CXXFLAGS = [
-    "-std=c++17"
+    "--disable-documentation"
+    "--enable-shared"
   ];
 
+  strictDeps = true;
+
   meta = {
     changelog = "https://github.com/jtv/libpqxx/releases/tag/${finalAttrs.version}";
     description = "C++ library to access PostgreSQL databases";
