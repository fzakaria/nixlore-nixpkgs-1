From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.piaf: add missing dependencies
Date: Fri, 06 Sep 2024 07:56:11 +0000
Message-ID: <340016.patch.285a90dc2ead@nixpkgs.nixlore.dev>
In-Reply-To: <340016@nixpkgs.nixlore.dev>
References: <340016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340016/commits/285a90dc2ead8d1642e1e24dc1572e5dda202313
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/piaf/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/piaf/default.nix b/pkgs/development/ocaml-modules/piaf/default.nix
index cc964df9ffbd..991764336657 100644
--- a/pkgs/development/ocaml-modules/piaf/default.nix
+++ b/pkgs/development/ocaml-modules/piaf/default.nix
@@ -1,6 +1,7 @@
 { alcotest-lwt
 , buildDunePackage
 , ocaml
+, bigarray-compat
 , dune-site
 , fetchurl
 , gluten-lwt-unix
@@ -9,6 +10,7 @@
 , magic-mime
 , mrmime
 , psq
+, rresult
 , uri
 }:
 
@@ -19,8 +21,6 @@ buildDunePackage rec {
   pname = "piaf";
   version = "0.1.0";
 
-  duneVersion = "3";
-
   src = fetchurl {
     url = "https://github.com/anmonteiro/piaf/releases/download/${version}/piaf-${version}.tbz";
     hash = "sha256-AMO+ptGox33Bi7u/H0SaeCU88XORrRU3UbLof3EwcmU=";
@@ -31,10 +31,12 @@ buildDunePackage rec {
   '';
 
   propagatedBuildInputs = [
+    bigarray-compat
     logs
     magic-mime
     mrmime
     psq
+    rresult
     uri
     gluten-lwt-unix
   ];
