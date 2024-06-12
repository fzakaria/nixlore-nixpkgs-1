From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/8]_ocamlPackages.stdcompat:_disable_for_OCaml_?= =?utf-8?q?=E2=89=A5_5.2?=
Date: Wed, 12 Jun 2024 09:34:58 +0000
Message-ID: <319289.patch.4ddd18e213cc@nixpkgs.nixlore.dev>
In-Reply-To: <319289@nixpkgs.nixlore.dev>
References: <319289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319289/commits/4ddd18e213ccf22025845dcf5ccda7eb297f7823
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4cfa6a587963d8b7c402e488f432e48c9bcec76b)
---
 pkgs/development/ocaml-modules/stdcompat/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/stdcompat/default.nix b/pkgs/development/ocaml-modules/stdcompat/default.nix
index 33e93967e192..23eeca421f5e 100644
--- a/pkgs/development/ocaml-modules/stdcompat/default.nix
+++ b/pkgs/development/ocaml-modules/stdcompat/default.nix
@@ -1,8 +1,12 @@
 { buildDunePackage
+, ocaml
 , lib
 , fetchurl
 }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.2")
+  "stdcompat is not available for OCaml ${ocaml.version}"
+
 buildDunePackage rec {
   pname = "stdcompat";
   version = "19";
