From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coqPackages.corn: missing coq-elpi dependency for master (> 8.19.0)
Date: Sat, 18 Jan 2025 13:15:50 +0000
Message-ID: <374801.patch.2d2e3adafc4f@nixpkgs.nixlore.dev>
In-Reply-To: <374801@nixpkgs.nixlore.dev>
References: <374801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374801/commits/2d2e3adafc4f7299f6d9a15d21f6d0c7282d5a69
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/corn/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/corn/default.nix b/pkgs/development/coq-modules/corn/default.nix
index d23217086622..05da9b148cb5 100644
--- a/pkgs/development/coq-modules/corn/default.nix
+++ b/pkgs/development/coq-modules/corn/default.nix
@@ -4,10 +4,11 @@
   coq,
   bignums,
   math-classes,
+  coq-elpi,
   version ? null,
 }:
 
-mkCoqDerivation rec {
+(mkCoqDerivation rec {
   pname = "corn";
   inherit version;
   defaultVersion =
@@ -59,4 +60,9 @@ mkCoqDerivation rec {
     description = "Coq library for constructive analysis";
     maintainers = [ maintainers.vbgl ];
   };
-}
+}).overrideAttrs
+  (o: {
+    propagatedBuildInputs =
+      o.propagatedBuildInputs
+      ++ lib.optional (lib.versions.isGt "8.19.0" o.version || o.version == "dev") coq-elpi;
+  })
