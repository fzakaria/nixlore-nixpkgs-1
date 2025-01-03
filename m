From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocl: 0.6.0 -> 6.0-unstable-2025-01-02
Date: Fri, 03 Jan 2025 19:16:48 +0000
Message-ID: <370699.patch.f5ef950cfe12@nixpkgs.nixlore.dev>
In-Reply-To: <370699@nixpkgs.nixlore.dev>
References: <370699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370699/commits/f5ef950cfe12ef5f85b10c5cb4ca2f2c3a7c2660
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes build with LLVM 19. The needed commit in question is https://github.com/pocl/pocl/commit/2ec5e820a9b5d58fb770cf9a3dc1795ca1a418d4 but it couldn't be applied automatically due to merge conflict. So let's move to unstable (latest commit as of now).

Additionally add johnrtitor as maintainer

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/po/pocl/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 795a3893d873..4f1d93a72eb8 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pocl";
-  version = "6.0";
+  version = "6.0-unstable-2025-01-02";
 
   src = fetchFromGitHub {
     owner = "pocl";
     repo = "pocl";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NHR9yrI6Odb/s/OBnEVifdcLEXvwqzAMZWpGViv2cJg=";
+    rev = "acf4ea163b7346d20b3023d41c1141f094acc755";
+    hash = "sha256-d/BD8YkdMYtu6yFlGNXrsz7PVIrzBvvYLU1JRv7ZJmc=";
   };
 
   cmakeFlags = [
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       jansol
+      johnrtitor
       xddxdd
     ];
     platforms = lib.platforms.unix;
