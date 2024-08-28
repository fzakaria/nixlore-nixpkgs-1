From: "Coosis" <42710023+Coosis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] codelldb: init at 1.10.0
Date: Wed, 28 Aug 2024 03:13:53 +0000
Message-ID: <337849.patch.459af4c9f2c0@nixpkgs.nixlore.dev>
In-Reply-To: <337849@nixpkgs.nixlore.dev>
References: <337849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337849/commits/459af4c9f2c0124d81895e41ace7b2c3dc69a00e
X-GitHub-Login: Coosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codelldb/package.nix | 66 ++++++++++++++--------------
 1 file changed, 32 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/co/codelldb/package.nix b/pkgs/by-name/co/codelldb/package.nix
index 0f6d32e8f17d..035c2b3784be 100644
--- a/pkgs/by-name/co/codelldb/package.nix
+++ b/pkgs/by-name/co/codelldb/package.nix
@@ -6,37 +6,35 @@
 }:
 
 let
-  binary =
-    if stdenv.system == "x86_64-linux" then
-      {
-        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-linux.vsix";
-        sha256 = "1jhjs2na8cjhd4yqib1vij33094sgf6lsxg9i13f2x0rh4czyayi";
-      }
-    else if stdenv.system == "aarch64-linux" then
-      {
-        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-linux.vsix";
-        sha256 = "01kxnbj9kq6sczcqp31g6xmx4l5dm4pawyqba8vlax9lg1hzd08a";
-      }
-    else if stdenv.system == "arm-linux" then
-      {
-        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-arm-linux.vsix";
-        sha256 = "1jb8mx5l06zg418qnw9v53yn4ni4yhkcg3yglfdrqdflagkmxz2b";
-      }
-    else if stdenv.system == "x86_64-darwin" then
-      {
-        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-darwin.vsix";
-        sha256 = "1kzm0hrg6ji2wjxhnsj45g49dq5kll8vb760131k8154f1b0vcci";
-      }
-    else if stdenv.system == "aarch64-darwin" then
-      {
-        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-darwin.vsix";
-        sha256 = "0hbs2rr4r8zlii3srbc9xbmn5wm3p88cdsx85xp2vibbf9d7kc2a";
-      }
-    else
-      {
-        url = "";
-        sha256 = "";
-      };
+  system = stdenv.system;
+  binaries = {
+    "x86_64-linux" = {
+      url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-linux.vsix";
+      sha256 = "1jhjs2na8cjhd4yqib1vij33094sgf6lsxg9i13f2x0rh4czyayi";
+    };
+    "aarch64-linux" = {
+      url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-linux.vsix";
+      sha256 = "01kxnbj9kq6sczcqp31g6xmx4l5dm4pawyqba8vlax9lg1hzd08a";
+    };
+    "arm-linux" = {
+      url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-arm-linux.vsix";
+      sha256 = "1jb8mx5l06zg418qnw9v53yn4ni4yhkcg3yglfdrqdflagkmxz2b";
+    };
+    "x86_64-darwin" = {
+      url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-darwin.vsix";
+      sha256 = "1kzm0hrg6ji2wjxhnsj45g49dq5kll8vb760131k8154f1b0vcci";
+    };
+    "aarch64-darwin" = {
+      url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-darwin.vsix";
+      sha256 = "0hbs2rr4r8zlii3srbc9xbmn5wm3p88cdsx85xp2vibbf9d7kc2a";
+    };
+  };
+  binary = lib.optionals (binaries ? stdenv.system) [
+    binaries.${stdenv.system} or {
+      url = "";
+      sha256 = "";
+    }
+  ] [ 0 ];
 in
 stdenv.mkDerivation {
   pname = "codelldb";
@@ -51,12 +49,12 @@ stdenv.mkDerivation {
 
   unpackPhase = ''
     mkdir -p $out/bin
-    unzip $src -d $out/bin
+    unzip $src -d $out
   '';
 
   installPhase = ''
-    ln -s $out/bin/extension/adapter/codelldb $out/bin/codelldb
-    chmod +x $out/bin/extension/adapter/codelldb
+    ln -s $out/extension/adapter/codelldb $out/bin/codelldb
+    chmod +x $out/extension/adapter/codelldb
     chmod +x $out/bin/codelldb
   '';
 
