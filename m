From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coqPackages.json: 0.1.3 -> 0.2.0
Date: Mon, 14 Oct 2024 11:42:08 +0000
Message-ID: <348516.patch.0231e3b87721@nixpkgs.nixlore.dev>
In-Reply-To: <348516@nixpkgs.nixlore.dev>
References: <348516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348516/commits/0231e3b87721952176049a747b9b4d3c5e716428
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/json/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/json/default.nix b/pkgs/development/coq-modules/json/default.nix
index 6638c8b211db..f30c238aafd0 100644
--- a/pkgs/development/coq-modules/json/default.nix
+++ b/pkgs/development/coq-modules/json/default.nix
@@ -1,6 +1,6 @@
 { lib, mkCoqDerivation, coq, parsec, MenhirLib, version ? null }:
 
-mkCoqDerivation {
+(mkCoqDerivation {
   pname = "json";
   owner = "liyishuai";
   repo = "coq-json";
@@ -8,19 +8,23 @@ mkCoqDerivation {
 
   defaultVersion = let inherit (lib.versions) range; in
     lib.switch coq.coq-version [
+      { case = range "8.14" "8.20"; out = "0.2.0"; }
       { case = range "8.14" "8.20"; out = "0.1.3"; }
     ] null;
   release = {
+    "0.2.0".sha256  = "sha256-qDRTgWLUvu4x3/d3BDcqo2I4W5ZmLyRiwuY/Tm/FuKA=";
     "0.1.3".sha256  = "sha256-lElAzW4IuX+BB6ngDjlyKn0MytLRfbhQanB+Lct/WR0=";
   };
   releaseRev = v: "v${v}";
 
   propagatedBuildInputs = [ parsec MenhirLib coq.ocamlPackages.menhir ];
 
-  buildFlags = [ "MENHIRFLAGS=--coq" "MENHIRFLAGS+=--coq-no-version-check" ];
+  useDuneifVersion = v: lib.versions.isGe "0.2.0" v || v == "dev";
 
   meta = {
     description = "From JSON to Coq, and vice versa.";
     license = lib.licenses.bsd3;
   };
-}
+}).overrideAttrs (o: lib.optionalAttrs (o.version != null
+    && lib.versions.isLt "0.2.0" o.version)
+  { buildFlags = [ "MENHIRFLAGS=--coq" "MENHIRFLAGS+=--coq-no-version-check" ]; })
