From: "Pierre Villemot" <pierre.villemot@ocamlpro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add lower bound for the assertion
Date: Tue, 06 May 2025 15:26:55 +0000
Message-ID: <404668.patch.c937f072f779@nixpkgs.nixlore.dev>
In-Reply-To: <404668@nixpkgs.nixlore.dev>
References: <404668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404668/commits/c937f072f7799728e2083ca170dcebf64c877ccb
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index 821af73a8cc7..4d834f272740 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -39,7 +39,7 @@ assert flambdaSupport -> lib.versionAtLeast version "4.03";
 assert spaceTimeSupport -> lib.versionAtLeast version "4.04" && lib.versionOlder version "4.12";
 assert unsafeStringSupport -> lib.versionAtLeast version "4.06" && lib.versionOlder version "5.0";
 assert framePointerSupport -> lib.versionAtLeast version "4.01";
-assert noNakedPointers -> lib.versionOlder version "5.0";
+assert noNakedPointers -> lib.versionAtLeast version "4.02" && lib.versionOlder version "5.0";
 
 let
   src =
