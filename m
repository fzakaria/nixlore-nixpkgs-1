From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ca-certs-nss: 3.103 -> 3.107
Date: Sun, 01 Dec 2024 05:21:57 +0000
Message-ID: <360669.patch.e5e661b30ab5@nixpkgs.nixlore.dev>
In-Reply-To: <360669@nixpkgs.nixlore.dev>
References: <360669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360669/commits/e5e661b30ab5a318e9d5ed313506a89e226f50e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 .../development/ocaml-modules/ca-certs-nss/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
index 9956dacf8885..f8e17420c44c 100644
--- a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildDunePackage
 , fetchurl
-, mirage-crypto
+, digestif
 , mirage-clock
 , x509
 , logs
@@ -13,19 +13,19 @@
 
 buildDunePackage rec {
   pname = "ca-certs-nss";
-  version = "3.103";
+  version = "3.107";
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ca-certs-nss/releases/download/v${version}/ca-certs-nss-${version}.tbz";
-    hash = "sha256-ZBwPBUwYuBBuzukgocEHBoqorotLmzHkjUYCmWRqYAw=";
+    hash = "sha256-VIT5cIa+MWpQlTLtywPp6Qx5jgCyNEyHRQcQWvXw/GA=";
   };
 
   propagatedBuildInputs = [
-    mirage-crypto
     mirage-clock
     x509
+    digestif
   ];
 
   buildInputs = [
