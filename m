From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.mathcomp: 1 -> 2
Date: Thu, 01 Aug 2024 13:49:07 +0000
Message-ID: <331530.patch.a06a5415bb10@nixpkgs.nixlore.dev>
In-Reply-To: <331530@nixpkgs.nixlore.dev>
References: <331530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331530/commits/a06a5415bb107bb400d5887ab9a63a9d1f37bf10
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index 51accc11d249..32a3cac12fe7 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -20,12 +20,12 @@ let
   withDoc = single && (args.withDoc or false);
   defaultVersion = let inherit (lib.versions) range; in
     lib.switch coq.coq-version [
+      { case = range "8.17" "8.20"; out = "2.2.0"; }
+      { case = range "8.17" "8.18"; out = "2.1.0"; }
+      { case = range "8.17" "8.18"; out = "2.0.0"; }
       { case = range "8.19" "8.20"; out = "1.19.0"; }
       { case = range "8.17" "8.18"; out = "1.18.0"; }
       { case = range "8.15" "8.18"; out = "1.17.0"; }
-      { case = range "8.16" "8.20"; out = "2.2.0"; }
-      { case = range "8.16" "8.18"; out = "2.1.0"; }
-      { case = range "8.16" "8.18"; out = "2.0.0"; }
       { case = range "8.13" "8.18"; out = "1.16.0"; }
       { case = range "8.14" "8.16"; out = "1.15.0"; }
       { case = range "8.11" "8.15"; out = "1.14.0"; }
