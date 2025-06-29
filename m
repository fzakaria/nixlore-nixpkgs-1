From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.interval: 4.11.1 -> 4.11.2
Date: Sun, 29 Jun 2025 13:52:35 +0000
Message-ID: <421000.patch.d7720479dc5b@nixpkgs.nixlore.dev>
In-Reply-To: <421000@nixpkgs.nixlore.dev>
References: <421000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421000/commits/d7720479dc5bde56f4745a76e710325a4e732b00
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/interval/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index 9ed1576170a0..eff13fb6b1f5 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -21,6 +21,7 @@ mkCoqDerivation rec {
     with lib.versions;
     lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
+        "4.11.2" = range "8.13" "9.0";
         "4.11.1" = range "8.13" "8.20";
         "4.10.0" = range "8.12" "8.19";
         "4.9.0" = range "8.12" "8.18";
@@ -32,6 +33,7 @@ mkCoqDerivation rec {
         "3.3.0" = range "8.5" "8.6";
       }
     )) null;
+  release."4.11.2".sha256 = "sha256-ouhjHtlxcqt06+Pt+UZAzwp83bVYPh3N+8jnsVvapSU=";
   release."4.11.1".sha256 = "sha256-QWZvU468rOhK796xCCEawW6rhCRTPnE0iLll9ynKflo=";
   release."4.11.0".sha256 = "sha256-vPwa4zSjyvxHLGDoNaBnHV2pb77dnQFbC50BL80fcvE=";
   release."4.10.0".sha256 = "sha256-MZJVoKGLXjDabdv9BuUSK1L9z1cubzC9cqVuWevKIXQ=";
