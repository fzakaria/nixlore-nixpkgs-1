From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_03/10]_ocamlPackages.reanalyze:_disable_for_OCaml_?= =?utf-8?q?=E2=89=A5_5.3?=
Date: Wed, 09 Apr 2025 20:37:10 +0000
Message-ID: <397478.patch.e1b463d1227c@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478/commits/e1b463d1227cef2fc7f7110501afd56045e61040
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/reanalyze/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/ocaml/reanalyze/default.nix b/pkgs/development/tools/ocaml/reanalyze/default.nix
index c3fc2a53d0d6..e4b36e1aebcb 100644
--- a/pkgs/development/tools/ocaml/reanalyze/default.nix
+++ b/pkgs/development/tools/ocaml/reanalyze/default.nix
@@ -1,10 +1,14 @@
 {
   lib,
+  ocaml,
   buildDunePackage,
   fetchFromGitHub,
   cppo,
 }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.3")
+  "reanalyze is not available for OCaml ${ocaml.version}"
+
 buildDunePackage rec {
   pname = "reanalyze";
   version = "2.25.1";
