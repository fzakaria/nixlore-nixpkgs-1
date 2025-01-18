From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coqPackages.itauto: add missing stdlib dependency
Date: Sat, 18 Jan 2025 13:15:49 +0000
Message-ID: <374801.patch.184a333ab583@nixpkgs.nixlore.dev>
In-Reply-To: <374801@nixpkgs.nixlore.dev>
References: <374801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374801/commits/184a333ab583857f8059dd52b856ebc704ab3a3a
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/itauto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/itauto/default.nix b/pkgs/development/coq-modules/itauto/default.nix
index 22f3eb2d9f21..ede84f75f6a7 100644
--- a/pkgs/development/coq-modules/itauto/default.nix
+++ b/pkgs/development/coq-modules/itauto/default.nix
@@ -75,7 +75,7 @@
   (
     o:
     lib.optionalAttrs (o.version == "dev" || lib.versionAtLeast o.version "8.16") {
-      propagatedBuildInputs = [ coq.ocamlPackages.findlib ];
+      propagatedBuildInputs = o.propagatedBuildInputs ++ [ coq.ocamlPackages.findlib ];
     }
     // lib.optionalAttrs (o.version == "dev" || lib.versionAtLeast o.version "8.18") {
       nativeBuildInputs = with coq.ocamlPackages; [
