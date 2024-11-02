From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnixxml: fix darwin build
Date: Sat, 02 Nov 2024 17:34:33 +0000
Message-ID: <353179.patch.5175000c08d4@nixpkgs.nixlore.dev>
In-Reply-To: <353179@nixpkgs.nixlore.dev>
References: <353179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353179/commits/5175000c08d4f6ddaa8a81d6e7f5b9236620dbf9
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnixxml/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libnixxml/default.nix b/pkgs/development/libraries/libnixxml/default.nix
index 7a9e0580e37e..fb2bfdde5c06 100644
--- a/pkgs/development/libraries/libnixxml/default.nix
+++ b/pkgs/development/libraries/libnixxml/default.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation {
   '';
 
   configureFlags = [ "--with-gd" "--with-glib" ];
-  CFLAGS = "-Wall";
+  CFLAGS = [
+    "-Wall"
+    "-std=c90"
+  ];
 
   strictDeps = true;
   nativeBuildInputs = [
