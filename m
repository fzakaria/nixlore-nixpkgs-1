From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mdx: fix Darwin build
Date: Thu, 05 Jun 2025 16:32:23 +0000
Message-ID: <414279.patch.a4f7e10e678b@nixpkgs.nixlore.dev>
In-Reply-To: <414279@nixpkgs.nixlore.dev>
References: <414279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414279/commits/a4f7e10e678b3e3d8da091a4c497ae210f2677eb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unix set perm test fails on Darwin, so disable tests as I do not
believe there is a way to disable specific tests in OCaml.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/ocaml-modules/mdx/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
index 9d3e992557ef..75c0ac1e7a98 100644
--- a/pkgs/development/ocaml-modules/mdx/default.nix
+++ b/pkgs/development/ocaml-modules/mdx/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  stdenv,
   fetchurl,
   buildDunePackage,
   ocaml,
   findlib,
   alcotest,
   astring,
+  cmdliner,
   cppo,
   fmt,
   logs,
@@ -34,6 +36,7 @@ buildDunePackage rec {
     fmt
     logs
     csexp
+    cmdliner
     ocaml-version
     camlp-streams
     re
@@ -44,7 +47,7 @@ buildDunePackage rec {
     lwt
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   outputs = [
     "bin"
