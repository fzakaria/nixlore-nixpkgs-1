From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coqeal: no longer depends on paramcoq
Date: Mon, 03 Feb 2025 10:48:52 +0000
Message-ID: <379070.patch.9ec71a0213fe@nixpkgs.nixlore.dev>
In-Reply-To: <379070@nixpkgs.nixlore.dev>
References: <379070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379070/commits/9ec71a0213fe222cb8fcd7f565343c5a9363a147
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coqeal/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
index eca10e366238..d748b956c42b 100644
--- a/pkgs/development/coq-modules/coqeal/default.nix
+++ b/pkgs/development/coq-modules/coqeal/default.nix
@@ -10,7 +10,8 @@
   version ? null,
 }:
 
-(mkCoqDerivation {
+let
+derivation = mkCoqDerivation {
 
   pname = "CoqEAL";
 
@@ -100,7 +101,6 @@
   propagatedBuildInputs = [
     mathcomp.algebra
     bignums
-    paramcoq
     multinomials
   ];
 
@@ -108,9 +108,17 @@
     description = "CoqEAL - The Coq Effective Algebra Library";
     license = lib.licenses.mit;
   };
-}).overrideAttrs
+};
+patched-derivation1 = derivation.overrideAttrs
   (o: {
     propagatedBuildInputs =
       o.propagatedBuildInputs
       ++ lib.optional (lib.versions.isGe "1.1" o.version || o.version == "dev") mathcomp-real-closed;
-  })
+  });
+patched-derivation = patched-derivation1.overrideAttrs
+  (o: {
+    propagatedBuildInputs =
+      o.propagatedBuildInputs
+      ++ lib.optional (lib.versions.isLe "2.0.3" o.version && o.version != "dev") paramcoq;
+  });
+in patched-derivation
