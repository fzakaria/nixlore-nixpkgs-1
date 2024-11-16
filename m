From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libpqxx: split outputs
Date: Sat, 16 Nov 2024 09:16:01 +0000
Message-ID: <356414.patch.038f8684d00b@nixpkgs.nixlore.dev>
In-Reply-To: <356414@nixpkgs.nixlore.dev>
References: <356414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356414/commits/038f8684d00b9a54b23b6ea3348a9ef82193a9ce
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 pkgs/by-name/li/libpqxx/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index c7e64c3f3e4f..d2ed5b35c617 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -17,13 +17,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-I5e0iqXlZqDOMa1PlnrxpcKt1c2mbnSbVQrpi1Gh25o=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
-    postgresql
+    postgresql.dev
     python3
   ];
 
   buildInputs = [
-    postgresql
+    postgresql.lib
   ];
 
   postPatch = ''
