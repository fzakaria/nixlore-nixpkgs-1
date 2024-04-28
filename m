From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mathemagix: add configure parameters
Date: Sun, 28 Apr 2024 20:30:57 +0000
Message-ID: <307556.patch.b4293087e3dd@nixpkgs.nixlore.dev>
In-Reply-To: <307556@nixpkgs.nixlore.dev>
References: <307556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307556/commits/b4293087e3dde7cdbe6a194b35b12cc7185ade46
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathemagix/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
index f9c53759dfb7..12680b639164 100644
--- a/pkgs/by-name/ma/mathemagix/package.nix
+++ b/pkgs/by-name/ma/mathemagix/package.nix
@@ -8,6 +8,18 @@
   libtool,
   gmp,
   mpfr,
+  enable-algebramix ? true,
+  enable-automagix ? true,
+  enable-basix ? true,
+  enable-mmcompileregg ? true,
+  enable-mmcompiler ? true,
+  enable-mmdoc ? true,
+  enable-numerix ? true,
+  enable-analyziz ? true,
+  enable-graphix ? true,
+  enable-symbolix ? true,
+  enable-mmxlight ? true,
+  enable-caas ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,6 +34,32 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  configureFlags = lib.optionals enable-algebramix [
+    "--enable-algebramix"
+  ] ++ lib.optionals enable-automagix [
+    "--enable-automagix"
+  ] ++ lib.optionals enable-analyziz [
+    "--enable-analyziz"
+  ] ++ lib.optionals enable-basix [
+    "--enable-basix"
+  ] ++ lib.optionals enable-caas [
+    "--enable-caas"
+  ] ++ lib.optionals enable-graphix [
+    "--enable-graphix"
+  ] ++ lib.optionals enable-mmcompileregg [
+    "--enable-mmcompileregg"
+  ] ++ lib.optionals enable-mmcompiler [
+    "--enable-mmcompiler"
+  ] ++ lib.optionals enable-mmdoc [
+    "--enable-mmdoc"
+  ] ++ lib.optionals enable-mmxlight [
+    "--enable-mmxlight"
+  ] ++ lib.optionals enable-numerix [
+    "--enable-numerix"
+  ] ++ lib.optionals enable-symbolix [
+    "--enable-symbolix"
+  ];
+
   buildInputs = [
     gmp
     libtool
