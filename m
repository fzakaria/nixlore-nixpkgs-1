From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vms-empire: 1.16 -> 1.17
Date: Sun, 26 May 2024 01:18:58 +0000
Message-ID: <314723.patch.b6cceadf9c8d@nixpkgs.nixlore.dev>
In-Reply-To: <314723@nixpkgs.nixlore.dev>
References: <314723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314723/commits/b6cceadf9c8d288d8c59a768c766089dbbee76fc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vms-empire/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vm/vms-empire/package.nix b/pkgs/by-name/vm/vms-empire/package.nix
index b51004af0d46..157d834ef914 100644
--- a/pkgs/by-name/vm/vms-empire/package.nix
+++ b/pkgs/by-name/vm/vms-empire/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vms-empire";
-  version = "1.16";
+  version = "1.17";
 
   src = fetchurl{
     url = "http://www.catb.org/~esr/vms-empire/vms-empire-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XETIbt/qVU+TpamPc2WQynqqUuZqkTUnItBprjg+gPk=";
+    hash = "sha256-AmHs6ojVcfglvvFvC9JzNWVS2t4Coqg8WwyNCM+sEno=";
   };
 
   nativeBuildInputs = [
@@ -34,8 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  # when true, can't find XML
-  strictDeps = false;
+  strictDeps = true;
 
   postBuild = ''
     xmlto man vms-empire.xml
@@ -53,8 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  hardeningDisable = [ "format" ];
-
   meta = {
     homepage = "http://catb.org/~esr/vms-empire/";
     description = "The ancestor of all expand/explore/exploit/exterminate games";
