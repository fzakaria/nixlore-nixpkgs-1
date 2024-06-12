From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/8]_ocamlPackages.ppx=5Fstubs:_disable_for_OCaml_?= =?utf-8?q?=E2=89=A5_5.2?=
Date: Wed, 12 Jun 2024 09:35:00 +0000
Message-ID: <319289.patch.ce84c61e85ea@nixpkgs.nixlore.dev>
In-Reply-To: <319289@nixpkgs.nixlore.dev>
References: <319289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319289/commits/ce84c61e85ea48f4c273e1e4b47fea0e7cd9cce9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a0c723b5eeccb31ba1ef317cb67dc173e4a3be7)
---
 pkgs/development/ocaml-modules/ppx_cstubs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ppx_cstubs/default.nix b/pkgs/development/ocaml-modules/ppx_cstubs/default.nix
index 7cf1a0d869e3..189efc3a675d 100644
--- a/pkgs/development/ocaml-modules/ppx_cstubs/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_cstubs/default.nix
@@ -1,4 +1,5 @@
 { lib
+, ocaml
 , fetchFromGitHub
 , buildDunePackage
 , bigarray-compat
@@ -12,6 +13,9 @@
 , findlib
 }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.2")
+  "ppx_cstubs is not available for OCaml ${ocaml.version}"
+
 buildDunePackage rec {
   pname = "ppx_cstubs";
   version = "0.7.0";
