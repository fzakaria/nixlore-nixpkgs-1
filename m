From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jasper: enable tests
Date: Mon, 13 May 2024 22:04:08 +0000
Message-ID: <311484.patch.78f72543dbf3@nixpkgs.nixlore.dev>
In-Reply-To: <311484@nixpkgs.nixlore.dev>
References: <311484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311484/commits/78f72543dbf30e78e24b4fc5a6364423b3f3ca6f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasper/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
index 34e517c81eab..c28cb338aded 100644
--- a/pkgs/by-name/ja/jasper/package.nix
+++ b/pkgs/by-name/ja/jasper/package.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Hmmoe1lzUR1DBwgg30KGfsIDzSNe5shghaieEXX/am4=";
   };
 
+  postPatch = ''
+    patchShebangs test/
+    patchShebangs build/sysinfo
+  '';
+
   outputs = [ "out" "dev" "doc" "lib" "man" ];
 
   nativeBuildInputs = [
@@ -55,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  doCheck = !stdenv.isDarwin;
+
   meta = {
     homepage = "https://jasper-software.github.io/jasper/";
     description = "Image processing/coding toolkit";
