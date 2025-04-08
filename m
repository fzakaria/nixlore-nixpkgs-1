From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.batteries: add missing dependency to ounit
Date: Tue, 08 Apr 2025 07:40:09 +0000
Message-ID: <397022.patch.6fe266421159@nixpkgs.nixlore.dev>
In-Reply-To: <397022@nixpkgs.nixlore.dev>
References: <397022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397022/commits/6fe266421159b5e63ffb21365c10a44b7b8bf56a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/batteries/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/batteries/default.nix b/pkgs/development/ocaml-modules/batteries/default.nix
index 3b2da021c212..a6a2974ce53c 100644
--- a/pkgs/development/ocaml-modules/batteries/default.nix
+++ b/pkgs/development/ocaml-modules/batteries/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildDunePackage,
   ocaml,
+  ounit,
   qtest,
   qcheck,
   num,
@@ -24,7 +25,10 @@ buildDunePackage rec {
   };
 
   nativeCheckInputs = [ qtest ];
-  checkInputs = [ qcheck ];
+  checkInputs = [
+    ounit
+    qcheck
+  ];
   propagatedBuildInputs = [
     camlp-streams
     num
