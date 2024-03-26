From: "Janez Troha" <239513+dz0ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update version
Date: Tue, 26 Mar 2024 11:54:13 +0000
Message-ID: <299164.patch.61a8f1c4e0b3@nixpkgs.nixlore.dev>
In-Reply-To: <299164@nixpkgs.nixlore.dev>
References: <299164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299164/commits/61a8f1c4e0b394889d0de59ab4d81c96bd7dc76c
X-GitHub-Login: dz0ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ogen/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/ogen/default.nix b/pkgs/tools/networking/ogen/default.nix
index 8d203a5ca881..1bb350b01522 100644
--- a/pkgs/tools/networking/ogen/default.nix
+++ b/pkgs/tools/networking/ogen/default.nix
@@ -1,25 +1,26 @@
 {
-  pkgs,
   lib,
+  buildGoModule,
+  fetchFromGitHub,
 }:
-pkgs.buildGoModule rec {
+buildGoModule rec {
   pname = "ogen";
-  version = "1.0.0";
+  version = "1.2.2";
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "ogen-go";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-wIcxICfBY5YHVqKHtHd2wzcaDmkzgp7eD6zEvnsRaIU=";
+    hash = "sha256-ZjeA9ogyMsoByBzdvikut93JT6s+8m1AyyPFtwEcYwY="
   };
 
   vendorHash = "sha256-EL8FcAnDMekHBIDRdGqQO4JNESjGC7MQ5aUcDkRqrbg=";
-  doCheck = false;
 
   subPackages = ["cmd/ogen"];
 
   meta = with lib; {
     description = "OpenAPI v3 code generator for go";
+    license = licenses.asl20;
     homepage = "https://github.com/ogen-go/ogen";
   };
 }
