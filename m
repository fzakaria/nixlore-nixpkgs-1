From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] !fixup Address @AndersonTorres feedback TIL, thanks !
Date: Sun, 28 Apr 2024 20:30:58 +0000
Message-ID: <307556.patch.cfb7448bf3bb@nixpkgs.nixlore.dev>
In-Reply-To: <307556@nixpkgs.nixlore.dev>
References: <307556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307556/commits/cfb7448bf3bbb01c1841f61b8e58c08c01a27585
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathemagix/package.nix | 61 +++++++++++---------------
 1 file changed, 25 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
index 12680b639164..647f42a072c0 100644
--- a/pkgs/by-name/ma/mathemagix/package.nix
+++ b/pkgs/by-name/ma/mathemagix/package.nix
@@ -8,18 +8,18 @@
   libtool,
   gmp,
   mpfr,
-  enable-algebramix ? true,
-  enable-automagix ? true,
-  enable-basix ? true,
-  enable-mmcompileregg ? true,
-  enable-mmcompiler ? true,
-  enable-mmdoc ? true,
-  enable-numerix ? true,
-  enable-analyziz ? true,
-  enable-graphix ? true,
-  enable-symbolix ? true,
-  enable-mmxlight ? true,
-  enable-caas ? true,
+  enableAlgebramix ? true,
+  enableAutomagix ? true,
+  enableBasix ? true,
+  enableMmcompileregg ? true,
+  enableMmcompiler ? true,
+  enableMmdoc ? true,
+  enableNumerix ? true,
+  enableAnalyziz ? true,
+  enableGraphix ? true,
+  enableSymbolix ? true,
+  enableMmxlight ? true,
+  enableCaas ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,30 +34,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  configureFlags = lib.optionals enable-algebramix [
-    "--enable-algebramix"
-  ] ++ lib.optionals enable-automagix [
-    "--enable-automagix"
-  ] ++ lib.optionals enable-analyziz [
-    "--enable-analyziz"
-  ] ++ lib.optionals enable-basix [
-    "--enable-basix"
-  ] ++ lib.optionals enable-caas [
-    "--enable-caas"
-  ] ++ lib.optionals enable-graphix [
-    "--enable-graphix"
-  ] ++ lib.optionals enable-mmcompileregg [
-    "--enable-mmcompileregg"
-  ] ++ lib.optionals enable-mmcompiler [
-    "--enable-mmcompiler"
-  ] ++ lib.optionals enable-mmdoc [
-    "--enable-mmdoc"
-  ] ++ lib.optionals enable-mmxlight [
-    "--enable-mmxlight"
-  ] ++ lib.optionals enable-numerix [
-    "--enable-numerix"
-  ] ++ lib.optionals enable-symbolix [
-    "--enable-symbolix"
+  configureFlags = [
+    (lib.enableFeature enableAlgebramix "algebramix")
+    (lib.enableFeature enableAutomagix "automagix")
+    (lib.enableFeature enableAnalyziz "analyziz")
+    (lib.enableFeature enableBasix "basix")
+    (lib.enableFeature enableCaas "caas")
+    (lib.enableFeature enableGraphix "graphix")
+    (lib.enableFeature enableMmcompileregg "mmcompileregg")
+    (lib.enableFeature enableMmcompiler "mmcompiler")
+    (lib.enableFeature enableMmdoc "mmdoc")
+    (lib.enableFeature enableMmxlight "mmxlight")
+    (lib.enableFeature enableNumerix "numerix")
+    (lib.enableFeature enableSymbolix "symbolix")
   ];
 
   buildInputs = [
