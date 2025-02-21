From: "xrtxn" <mihok.martin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add xrtxn, jpexs 20.1.0 -> 22.0.2
Date: Fri, 21 Feb 2025 22:05:35 +0000
Message-ID: <384057.patch.86787e9f5a40@nixpkgs.nixlore.dev>
In-Reply-To: <384057@nixpkgs.nixlore.dev>
References: <384057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384057/commits/86787e9f5a409448abe7638cfc50731b904ecddf
X-GitHub-Login: xrtxn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/by-name/jp/jpexs/package.nix | 8 +++++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3d5ce0f4d991..ef58565f4c8d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25593,6 +25593,12 @@
     githubId = 46590321;
     name = "xrelkd";
   };
+  xrtxn = {
+    email = "mihok.martin@protonmail.com";
+    github = "xrtxn";
+    githubId = 47603387;
+    name = "Mihók Martin";
+  };
   xtrayambak = {
     github = "xTrayambak";
     githubId = 59499552;
diff --git a/pkgs/by-name/jp/jpexs/package.nix b/pkgs/by-name/jp/jpexs/package.nix
index 02fb80bdad06..5a81f3d79daa 100644
--- a/pkgs/by-name/jp/jpexs/package.nix
+++ b/pkgs/by-name/jp/jpexs/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jpexs";
-  version = "20.1.0";
+  version = "22.0.2";
 
   src = fetchzip {
     url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
-    hash = "sha256-ytGtylhyNSdKfuPclZRJasOb/cskW65hMd4NM/q+/Ko=";
+    hash = "sha256-YgcUzJYGbC0KTfMg3eQFxQyyLtjmer3VkQmb6XrlCFY=";
     stripRoot = false;
   };
 
@@ -62,6 +62,8 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3;
     platforms = jdk8.meta.platforms;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      xrtxn
+    ];
   };
 }
